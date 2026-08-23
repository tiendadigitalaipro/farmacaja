class Producto {
  static const unidades = ['und', 'caja', 'blister', 'frasco', 'tubo', 'ampolla'];

  final int id;
  final String nombre;
  final String emoji;
  final String categoria;
  final double precio;
  final double costo;
  final double stock;
  final double stockMin;
  final String unidad;
  final String? imagen;
  final String principioActivo;
  final String presentacion;
  final String lote;
  final DateTime? vencimiento;
  final bool requiereReceta;

  const Producto({
    required this.id,
    required this.nombre,
    this.emoji = '💊',
    this.categoria = 'Analgésicos',
    required this.precio,
    this.costo = 0,
    this.stock = 0,
    this.stockMin = 5,
    this.unidad = 'caja',
    this.imagen,
    this.principioActivo = '',
    this.presentacion = 'Caja x10 tabletas',
    this.lote = '',
    this.vencimiento,
    this.requiereReceta = false,
  });

  bool get stockBajo => stock <= stockMin;

  /// Días hasta vencer (negativo si ya venció). null = sin fecha registrada.
  int? get diasParaVencer {
    if (vencimiento == null) return null;
    final hoy = DateTime.now();
    final hoySinHora = DateTime(hoy.year, hoy.month, hoy.day);
    return vencimiento!.difference(hoySinHora).inDays;
  }

  bool get vencido => (diasParaVencer ?? 999) <= 0;
  bool get proximoAVencer => (diasParaVencer ?? 999) > 0 && (diasParaVencer ?? 999) <= 30;

  Producto copyWith({
    String? nombre,
    String? emoji,
    String? categoria,
    double? precio,
    double? costo,
    double? stock,
    double? stockMin,
    String? unidad,
    String? imagen,
    String? principioActivo,
    String? presentacion,
    String? lote,
    DateTime? vencimiento,
    bool? requiereReceta,
  }) {
    return Producto(
      id: id,
      nombre: nombre ?? this.nombre,
      emoji: emoji ?? this.emoji,
      categoria: categoria ?? this.categoria,
      precio: precio ?? this.precio,
      costo: costo ?? this.costo,
      stock: stock ?? this.stock,
      stockMin: stockMin ?? this.stockMin,
      unidad: unidad ?? this.unidad,
      imagen: imagen ?? this.imagen,
      principioActivo: principioActivo ?? this.principioActivo,
      presentacion: presentacion ?? this.presentacion,
      lote: lote ?? this.lote,
      vencimiento: vencimiento ?? this.vencimiento,
      requiereReceta: requiereReceta ?? this.requiereReceta,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'emoji': emoji,
        'categoria': categoria,
        'precio': precio,
        'costo': costo,
        'stock': stock,
        'stockMin': stockMin,
        'unidad': unidad,
        'imagen': imagen,
        'principioActivo': principioActivo,
        'presentacion': presentacion,
        'lote': lote,
        'vencimiento': vencimiento?.toIso8601String(),
        'requiereReceta': requiereReceta,
      };

  factory Producto.fromJson(Map<String, dynamic> json) => Producto(
        id: json['id'] as int,
        nombre: json['nombre'] ?? '',
        emoji: json['emoji'] ?? '💊',
        categoria: json['categoria'] ?? 'Analgésicos',
        precio: (json['precio'] as num?)?.toDouble() ?? 0,
        costo: (json['costo'] as num?)?.toDouble() ?? 0,
        stock: (json['stock'] as num?)?.toDouble() ?? 0,
        stockMin: (json['stockMin'] as num?)?.toDouble() ?? 5,
        unidad: json['unidad'] ?? 'caja',
        imagen: json['imagen'] as String?,
        principioActivo: json['principioActivo'] ?? '',
        presentacion: json['presentacion'] ?? 'Caja x10 tabletas',
        lote: json['lote'] ?? '',
        vencimiento: json['vencimiento'] != null ? DateTime.tryParse(json['vencimiento']) : null,
        requiereReceta: json['requiereReceta'] as bool? ?? false,
      );
}
