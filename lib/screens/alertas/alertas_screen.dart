import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/producto.dart';
import '../../state/productos_controller.dart';
import '../../theme/app_theme.dart';

class AlertasScreen extends StatelessWidget {
  const AlertasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productos = context.watch<ProductosController>().productos;
    final vencidos = productos.where((p) => p.vencido && p.vencimiento != null).toList()
      ..sort((a, b) => a.vencimiento!.compareTo(b.vencimiento!));
    final proximos = productos.where((p) => p.proximoAVencer).toList()
      ..sort((a, b) => a.vencimiento!.compareTo(b.vencimiento!));
    final stockBajo = productos.where((p) => p.stockBajo).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, title: const Text('Alertas', style: TextStyle(color: Colors.white))),
      body: (vencidos.isEmpty && proximos.isEmpty && stockBajo.isEmpty)
          ? Center(child: Text('✅ Sin alertas activas', style: TextStyle(color: AppColors.teal.withValues(alpha: 0.8), fontSize: 14)))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              children: [
                if (vencidos.isNotEmpty) ..._seccion('💊 Vencidos', vencidos, Colors.redAccent, (p) => 'Venció el ${p.vencimiento!.day}/${p.vencimiento!.month}/${p.vencimiento!.year}'),
                if (proximos.isNotEmpty) ..._seccion('⏰ Vencen en 30 días', proximos, AppColors.coral, (p) => '${p.diasParaVencer} día(s) — vence ${p.vencimiento!.day}/${p.vencimiento!.month}/${p.vencimiento!.year}'),
                if (stockBajo.isNotEmpty) ..._seccion('📦 Stock bajo', stockBajo, Colors.orangeAccent, (p) => 'Quedan ${p.stock.toStringAsFixed(0)} ${p.unidad} (mínimo ${p.stockMin.toStringAsFixed(0)})'),
              ],
            ),
    );
  }

  List<Widget> _seccion(String titulo, List<Producto> items, Color color, String Function(Producto) subtitulo) {
    return [
      Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Text(titulo, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 14))),
      ...items.map((p) => Card(
            child: ListTile(
              leading: Text(p.emoji, style: const TextStyle(fontSize: 22)),
              title: Text(p.nombre, style: const TextStyle(color: Colors.white)),
              subtitle: Text(subtitulo(p), style: TextStyle(color: color, fontSize: 12)),
              trailing: p.lote.isNotEmpty ? Text('Lote ${p.lote}', style: const TextStyle(color: Colors.white38, fontSize: 11)) : null,
            ),
          )),
      const SizedBox(height: 8),
    ];
  }
}
