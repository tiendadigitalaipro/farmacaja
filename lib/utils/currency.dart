/// Formato dual USD/local — FarmaCaja siempre muestra el monto en dólares y
/// su equivalente en la moneda del país configurado (símbolo dinámico:
/// Bs en Venezuela, S/ en Perú, $ COP en Colombia, etc.), a diferencia de
/// las apps solo-Venezuela del catálogo que usan un símbolo fijo.
String formatMoney(double n) {
  final fixed = n.toStringAsFixed(2);
  final parts = fixed.split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (m) => ',',
  );
  return '\$ $intPart.${parts[1]}';
}

String formatLocal(double n, double tasa, String simboloLocal) {
  final fixed = (n * tasa).toStringAsFixed(2);
  final parts = fixed.split('.');
  final intPart = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (m) => ',',
  );
  return '$simboloLocal $intPart.${parts[1]}';
}
