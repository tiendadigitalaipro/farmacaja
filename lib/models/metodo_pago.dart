/// Un método de pago propio de un país (ej. Nequi en Colombia, Yape en Perú).
class MetodoPago {
  final String id;
  final String label;
  final String icon;

  /// 'USD' (siempre en dólares), 'LOCAL' (moneda del país) o 'MIX' (mixto/fiado).
  final String moneda;

  const MetodoPago({required this.id, required this.label, required this.icon, required this.moneda});

  bool get esEfectivo => id.startsWith('ef');
}

/// Un país soportado, con su moneda local, tasa por defecto y sus propios
/// métodos de pago — port fiel de PAISES en farmacia (FARMACIAPRO-PLUS).
class Pais {
  final String codigo;
  final String nombre;
  final String monedaLocal;
  final String monedaLocalNombre;
  final String simboloLocal;
  final double tasaDefault;
  final String tasaLabel;
  final List<MetodoPago> metodos;

  const Pais({
    required this.codigo,
    required this.nombre,
    required this.monedaLocal,
    required this.monedaLocalNombre,
    required this.simboloLocal,
    required this.tasaDefault,
    required this.tasaLabel,
    required this.metodos,
  });

  /// true si el país usa el dólar como moneda local (tasa fija = 1, sin
  /// segunda moneda que mostrar).
  bool get dolarizado => monedaLocal == 'USD';
}

const List<Pais> paises = [
  Pais(
    codigo: 'VE', nombre: 'Venezuela', monedaLocal: 'Bs', monedaLocalNombre: 'Bolívar',
    simboloLocal: 'Bs', tasaDefault: 649, tasaLabel: 'Tasa BCV (Bs por \$1)',
    metodos: [
      MetodoPago(id: 'efusd', label: 'Efectivo \$', icon: '💵', moneda: 'USD'),
      MetodoPago(id: 'efbs', label: 'Efectivo Bs', icon: '💰', moneda: 'LOCAL'),
      MetodoPago(id: 'pmovil', label: 'Pago Móvil', icon: '📱', moneda: 'LOCAL'),
      MetodoPago(id: 'pcred', label: 'Punto Crédito', icon: '💳', moneda: 'LOCAL'),
      MetodoPago(id: 'pdeb', label: 'Punto Débito', icon: '💳', moneda: 'LOCAL'),
      MetodoPago(id: 'trans', label: 'Transferencia', icon: '🔁', moneda: 'LOCAL'),
      MetodoPago(id: 'zelle', label: 'Zelle', icon: '🏦', moneda: 'USD'),
      MetodoPago(id: 'binance', label: 'Binance Pay', icon: '₿', moneda: 'USD'),
      MetodoPago(id: 'fiado', label: 'Fiado', icon: '📝', moneda: 'LOCAL'),
      MetodoPago(id: 'mixto', label: 'Mixto', icon: '🔀', moneda: 'MIX'),
    ],
  ),
  Pais(
    codigo: 'CO', nombre: 'Colombia', monedaLocal: 'COP', monedaLocalNombre: 'Peso Colombiano',
    simboloLocal: '\$', tasaDefault: 4100, tasaLabel: 'TRM (COP por \$1)',
    metodos: [
      MetodoPago(id: 'efusd', label: 'Efectivo US\$', icon: '💵', moneda: 'USD'),
      MetodoPago(id: 'efcop', label: 'Efectivo COP', icon: '💰', moneda: 'LOCAL'),
      MetodoPago(id: 'nequi', label: 'Nequi', icon: '📱', moneda: 'LOCAL'),
      MetodoPago(id: 'davi', label: 'Daviplata', icon: '📱', moneda: 'LOCAL'),
      MetodoPago(id: 'banco', label: 'Bancolombia', icon: '🏦', moneda: 'LOCAL'),
      MetodoPago(id: 'trans', label: 'Transferencia', icon: '🔁', moneda: 'LOCAL'),
      MetodoPago(id: 'fiado', label: 'Fiado', icon: '📝', moneda: 'LOCAL'),
      MetodoPago(id: 'mixto', label: 'Mixto', icon: '🔀', moneda: 'MIX'),
    ],
  ),
  Pais(
    codigo: 'PE', nombre: 'Perú', monedaLocal: 'PEN', monedaLocalNombre: 'Sol Peruano',
    simboloLocal: 'S/', tasaDefault: 3.75, tasaLabel: 'Tipo de Cambio (S/ por \$1)',
    metodos: [
      MetodoPago(id: 'efusd', label: 'Efectivo \$', icon: '💵', moneda: 'USD'),
      MetodoPago(id: 'efsol', label: 'Efectivo S/', icon: '💰', moneda: 'LOCAL'),
      MetodoPago(id: 'yape', label: 'Yape', icon: '📱', moneda: 'LOCAL'),
      MetodoPago(id: 'plin', label: 'Plin', icon: '📱', moneda: 'LOCAL'),
      MetodoPago(id: 'trans', label: 'Transferencia', icon: '🔁', moneda: 'LOCAL'),
      MetodoPago(id: 'fiado', label: 'Fiado', icon: '📝', moneda: 'LOCAL'),
      MetodoPago(id: 'mixto', label: 'Mixto', icon: '🔀', moneda: 'MIX'),
    ],
  ),
  Pais(
    codigo: 'EC', nombre: 'Ecuador', monedaLocal: 'USD', monedaLocalNombre: 'Dólar',
    simboloLocal: '\$', tasaDefault: 1, tasaLabel: 'País dolarizado (tasa=1)',
    metodos: [
      MetodoPago(id: 'efusd', label: 'Efectivo \$', icon: '💵', moneda: 'USD'),
      MetodoPago(id: 'trans', label: 'Transferencia', icon: '🔁', moneda: 'USD'),
      MetodoPago(id: 'deuna', label: 'De Una', icon: '📱', moneda: 'USD'),
      MetodoPago(id: 'fiado', label: 'Fiado', icon: '📝', moneda: 'USD'),
    ],
  ),
  Pais(
    codigo: 'BO', nombre: 'Bolivia', monedaLocal: 'BOB', monedaLocalNombre: 'Boliviano',
    simboloLocal: 'Bs.', tasaDefault: 6.91, tasaLabel: 'Tipo de Cambio (Bs. por \$1)',
    metodos: [
      MetodoPago(id: 'efusd', label: 'Efectivo \$', icon: '💵', moneda: 'USD'),
      MetodoPago(id: 'efbob', label: 'Efectivo Bs.', icon: '💰', moneda: 'LOCAL'),
      MetodoPago(id: 'tigo', label: 'Tigo Money', icon: '📱', moneda: 'LOCAL'),
      MetodoPago(id: 'trans', label: 'Transferencia', icon: '🔁', moneda: 'LOCAL'),
      MetodoPago(id: 'fiado', label: 'Fiado', icon: '📝', moneda: 'LOCAL'),
    ],
  ),
  Pais(
    codigo: 'PA', nombre: 'Panamá', monedaLocal: 'USD', monedaLocalNombre: 'Dólar',
    simboloLocal: '\$', tasaDefault: 1, tasaLabel: 'País dolarizado (tasa=1)',
    metodos: [
      MetodoPago(id: 'efusd', label: 'Efectivo \$', icon: '💵', moneda: 'USD'),
      MetodoPago(id: 'trans', label: 'Transferencia', icon: '🔁', moneda: 'USD'),
      MetodoPago(id: 'yappy', label: 'Yappy', icon: '📱', moneda: 'USD'),
      MetodoPago(id: 'fiado', label: 'Fiado', icon: '📝', moneda: 'USD'),
    ],
  ),
  Pais(
    codigo: 'DO', nombre: 'Rep. Dominicana', monedaLocal: 'DOP', monedaLocalNombre: 'Peso Dominicano',
    simboloLocal: 'RD\$', tasaDefault: 58.5, tasaLabel: 'Tipo de Cambio (RD\$ por \$1)',
    metodos: [
      MetodoPago(id: 'efusd', label: 'Efectivo \$', icon: '💵', moneda: 'USD'),
      MetodoPago(id: 'efrd', label: 'Efectivo RD\$', icon: '💰', moneda: 'LOCAL'),
      MetodoPago(id: 'trans', label: 'Transferencia', icon: '🔁', moneda: 'LOCAL'),
      MetodoPago(id: 'card', label: 'Tarjeta', icon: '💳', moneda: 'LOCAL'),
      MetodoPago(id: 'fiado', label: 'Fiado', icon: '📝', moneda: 'LOCAL'),
    ],
  ),
];

Pais paisPorCodigo(String codigo) => paises.firstWhere((p) => p.codigo == codigo, orElse: () => paises.first);
