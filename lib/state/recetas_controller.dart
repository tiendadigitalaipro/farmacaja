import 'package:flutter/material.dart';
import '../data/app_database.dart';
import '../models/receta.dart';

class RecetasController extends ChangeNotifier {
  final List<Receta> recetas = [];

  Future<void> cargar() async {
    await AppDatabase.init();
    final json = AppDatabase.getJson('recetas') as List?;
    recetas
      ..clear()
      ..addAll((json ?? []).map((r) => Receta.fromJson(r)));
    notifyListeners();
  }

  Future<void> _guardar() async {
    await AppDatabase.setJson('recetas', recetas.map((r) => r.toJson()).toList());
  }

  int _siguienteId() => recetas.isEmpty ? 1 : (recetas.map((r) => r.id).reduce((a, b) => a > b ? a : b) + 1);

  Future<void> registrar({required String paciente, String medico = '', required String medicamento, String indicaciones = '', int? ventaId}) async {
    recetas.insert(0, Receta(
      id: _siguienteId(),
      fecha: DateTime.now(),
      paciente: paciente,
      medico: medico,
      medicamento: medicamento,
      indicaciones: indicaciones,
      ventaId: ventaId,
    ));
    await _guardar();
    notifyListeners();
  }

  Future<void> eliminar(int id) async {
    recetas.removeWhere((r) => r.id == id);
    await _guardar();
    notifyListeners();
  }
}
