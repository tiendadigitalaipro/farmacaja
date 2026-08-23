import 'metodo_pago.dart';

class AppConfig {
  final String nombre;
  final String rif;
  final String telefono;
  final String pais;
  final double tasa;

  const AppConfig({
    this.nombre = 'Mi Farmacia',
    this.rif = '',
    this.telefono = '',
    this.pais = 'VE',
    this.tasa = 649,
  });

  Pais get paisConfig => paisPorCodigo(pais);

  AppConfig copyWith({String? nombre, String? rif, String? telefono, String? pais, double? tasa}) {
    return AppConfig(
      nombre: nombre ?? this.nombre,
      rif: rif ?? this.rif,
      telefono: telefono ?? this.telefono,
      pais: pais ?? this.pais,
      tasa: tasa ?? this.tasa,
    );
  }

  Map<String, dynamic> toJson() => {
        'nombre': nombre,
        'rif': rif,
        'telefono': telefono,
        'pais': pais,
        'tasa': tasa,
      };

  factory AppConfig.fromJson(Map<String, dynamic> json) => AppConfig(
        nombre: json['nombre'] ?? 'Mi Farmacia',
        rif: json['rif'] ?? '',
        telefono: json['telefono'] ?? '',
        pais: json['pais'] ?? 'VE',
        tasa: (json['tasa'] as num?)?.toDouble() ?? 649,
      );
}
