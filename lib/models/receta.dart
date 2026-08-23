/// Receta médica asociada a una venta con medicamentos controlados —
/// equivalente al módulo Recetas de FARMACIAPRO-PLUS.
class Receta {
  final int id;
  final DateTime fecha;
  final String paciente;
  final String medico;
  final String medicamento;
  final String indicaciones;
  final int? ventaId;

  const Receta({
    required this.id,
    required this.fecha,
    required this.paciente,
    this.medico = '',
    required this.medicamento,
    this.indicaciones = '',
    this.ventaId,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'fecha': fecha.toIso8601String(),
        'paciente': paciente,
        'medico': medico,
        'medicamento': medicamento,
        'indicaciones': indicaciones,
        'ventaId': ventaId,
      };

  factory Receta.fromJson(Map<String, dynamic> json) => Receta(
        id: json['id'] as int,
        fecha: DateTime.tryParse(json['fecha'] ?? '') ?? DateTime.now(),
        paciente: json['paciente'] ?? '',
        medico: json['medico'] ?? '',
        medicamento: json['medicamento'] ?? '',
        indicaciones: json['indicaciones'] ?? '',
        ventaId: json['ventaId'] as int?,
      );
}
