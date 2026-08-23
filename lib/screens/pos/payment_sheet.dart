import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/metodo_pago.dart';
import '../../services/analytics_service.dart';
import '../../state/cart_controller.dart';
import '../../state/clientes_controller.dart';
import '../../state/configuracion_controller.dart';
import '../../state/productos_controller.dart';
import '../../theme/app_theme.dart';
import '../../utils/currency.dart';

class PaymentSheet extends StatefulWidget {
  const PaymentSheet({super.key});

  @override
  State<PaymentSheet> createState() => _PaymentSheetState();
}

class _PaymentSheetState extends State<PaymentSheet> {
  MetodoPago? _seleccionado;
  final _recibidoCtrl = TextEditingController();
  int? _clienteId;
  bool _procesando = false;

  @override
  void dispose() {
    _recibidoCtrl.dispose();
    super.dispose();
  }

  Future<void> _confirmar() async {
    final metodo = _seleccionado;
    if (metodo == null) return;
    final cart = context.read<CartController>();
    final productos = context.read<ProductosController>();
    final clientes = context.read<ClientesController>();
    final esFiado = metodo.id == 'fiado';

    if (esFiado && _clienteId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Selecciona un cliente para fiar'), backgroundColor: Colors.redAccent));
      return;
    }

    setState(() => _procesando = true);
    try {
      double recibidoUsd;
      if (metodo.esEfectivo) {
        final recibido = double.tryParse(_recibidoCtrl.text) ?? cart.total;
        recibidoUsd = metodo.moneda == 'LOCAL' ? recibido / cart.tasaCambio : recibido;
      } else {
        recibidoUsd = cart.total;
      }

      final items = List.of(cart.items);
      final venta = await cart.confirmarVenta(metodo: metodo.label, recibidoUsd: recibidoUsd);
      for (final item in items) {
        await productos.ajustarStock(item.productId, -item.qty);
      }
      if (esFiado) {
        await clientes.registrarFiado(_clienteId!, cart.total == 0 ? venta.totalUsd : venta.totalUsd);
      }
      AnalyticsService.track('venta_registrada', {
        'metodo_pago': metodo.label,
        'total_usd': venta.totalUsd,
        'cantidad_items': items.length,
        'es_fiado': esFiado,
      });
      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('✅ Venta registrada'), backgroundColor: Colors.green.shade700));
    } finally {
      if (mounted) setState(() => _procesando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final clientes = context.watch<ClientesController>().clientes;
    final config = context.watch<ConfiguracionController>().config;
    final pais = config.paisConfig;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 16 + MediaQuery.of(context).viewInsets.bottom),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Método de pago', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text('Total: ${formatMoney(cart.total)}  ·  ${formatLocal(cart.total, cart.tasaCambio, pais.simboloLocal)}', style: const TextStyle(color: AppColors.teal, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 2.6),
                itemCount: pais.metodos.length,
                itemBuilder: (context, i) {
                  final m = pais.metodos[i];
                  final activo = m.id == _seleccionado?.id;
                  return InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => setState(() => _seleccionado = m),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(color: activo ? AppColors.teal.withValues(alpha: 0.15) : AppColors.surfaceLight, borderRadius: BorderRadius.circular(10), border: Border.all(color: activo ? AppColors.teal : Colors.transparent)),
                      child: Row(
                        children: [
                          Text(m.icon, style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Expanded(child: Text(m.label, style: TextStyle(color: activo ? Colors.white : Colors.white70, fontSize: 13), overflow: TextOverflow.ellipsis)),
                        ],
                      ),
                    ),
                  );
                },
              ),
              if (_seleccionado?.id == 'fiado') ...[
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  initialValue: _clienteId,
                  dropdownColor: AppColors.surfaceLight,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(labelText: 'Cliente *'),
                  items: clientes.map((c) => DropdownMenuItem(value: c.id, child: Text('${c.nombre} (debe ${formatMoney(c.deuda)})'))).toList(),
                  onChanged: (v) => setState(() => _clienteId = v),
                ),
              ],
              if (_seleccionado?.esEfectivo == true) ...[
                const SizedBox(height: 16),
                TextField(
                  controller: _recibidoCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(labelText: _seleccionado!.moneda == 'LOCAL' ? 'Monto recibido (${pais.simboloLocal})' : 'Monto recibido (\$)'),
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: (_seleccionado == null || _procesando) ? null : _confirmar,
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.teal, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                child: _procesando ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Text('✅ Confirmar venta', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
