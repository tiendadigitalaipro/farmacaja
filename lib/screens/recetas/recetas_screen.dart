import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/recetas_controller.dart';
import '../../theme/app_theme.dart';

class RecetasScreen extends StatefulWidget {
  const RecetasScreen({super.key});

  @override
  State<RecetasScreen> createState() => _RecetasScreenState();
}

class _RecetasScreenState extends State<RecetasScreen> {
  final _pacienteCtrl = TextEditingController();
  final _medicoCtrl = TextEditingController();
  final _medicamentoCtrl = TextEditingController();
  final _indicacionesCtrl = TextEditingController();

  @override
  void dispose() {
    _pacienteCtrl.dispose();
    _medicoCtrl.dispose();
    _medicamentoCtrl.dispose();
    _indicacionesCtrl.dispose();
    super.dispose();
  }

  void _abrirFormulario() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 16 + MediaQuery.of(ctx).viewInsets.bottom),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Registrar receta', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 16),
                TextField(controller: _pacienteCtrl, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Paciente *')),
                const SizedBox(height: 12),
                TextField(controller: _medicoCtrl, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Médico')),
                const SizedBox(height: 12),
                TextField(controller: _medicamentoCtrl, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Medicamento(s) *')),
                const SizedBox(height: 12),
                TextField(controller: _indicacionesCtrl, maxLines: 2, style: const TextStyle(color: Colors.white), decoration: const InputDecoration(labelText: 'Indicaciones')),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    if (_pacienteCtrl.text.trim().isEmpty || _medicamentoCtrl.text.trim().isEmpty) {
                      ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content: Text('Paciente y medicamento son obligatorios'), backgroundColor: Colors.redAccent));
                      return;
                    }
                    context.read<RecetasController>().registrar(
                          paciente: _pacienteCtrl.text.trim(),
                          medico: _medicoCtrl.text.trim(),
                          medicamento: _medicamentoCtrl.text.trim(),
                          indicaciones: _indicacionesCtrl.text.trim(),
                        );
                    _pacienteCtrl.clear();
                    _medicoCtrl.clear();
                    _medicamentoCtrl.clear();
                    _indicacionesCtrl.clear();
                    Navigator.pop(ctx);
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.teal, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(52), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                  child: const Text('Guardar receta', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final recetas = context.watch<RecetasController>().recetas;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, title: const Text('Recetas', style: TextStyle(color: Colors.white))),
      floatingActionButton: FloatingActionButton(heroTag: 'recetas_fab', backgroundColor: AppColors.teal, foregroundColor: Colors.white, onPressed: _abrirFormulario, child: const Icon(Icons.add)),
      body: recetas.isEmpty
          ? Center(child: Text('No hay recetas registradas.\nToca + para registrar la primera.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withValues(alpha: 0.5))))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              itemCount: recetas.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final r = recetas[i];
                return Card(
                  child: ListTile(
                    leading: const CircleAvatar(backgroundColor: Color(0x330EA5A0), child: Text('📋')),
                    title: Text(r.paciente, style: const TextStyle(color: Colors.white)),
                    subtitle: Text('${r.medicamento}${r.medico.isNotEmpty ? ' · Dr. ${r.medico}' : ''}\n${r.fecha.day}/${r.fecha.month}/${r.fecha.year}', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                    isThreeLine: true,
                    trailing: IconButton(icon: const Icon(Icons.delete_outline, color: Colors.white38), onPressed: () => context.read<RecetasController>().eliminar(r.id)),
                  ),
                );
              },
            ),
    );
  }
}
