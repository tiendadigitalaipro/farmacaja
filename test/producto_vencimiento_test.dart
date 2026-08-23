import 'package:flutter_test/flutter_test.dart';
import 'package:farmacaja/models/producto.dart';

void main() {
  group('Vencimiento de medicamentos', () {
    test('un medicamento vencido ayer se marca vencido, no próximo a vencer', () {
      final p = Producto(id: 1, nombre: 'Amoxicilina', precio: 5, vencimiento: DateTime.now().subtract(const Duration(days: 1)));
      expect(p.vencido, isTrue);
      expect(p.proximoAVencer, isFalse);
    });

    test('un medicamento que vence en 15 días está próximo a vencer', () {
      final p = Producto(id: 2, nombre: 'Paracetamol', precio: 2, vencimiento: DateTime.now().add(const Duration(days: 15)));
      expect(p.vencido, isFalse);
      expect(p.proximoAVencer, isTrue);
      expect(p.diasParaVencer, 15);
    });

    test('un medicamento que vence en 90 días no genera ninguna alerta', () {
      final p = Producto(id: 3, nombre: 'Vitamina C', precio: 3, vencimiento: DateTime.now().add(const Duration(days: 90)));
      expect(p.vencido, isFalse);
      expect(p.proximoAVencer, isFalse);
    });

    test('sin fecha de vencimiento registrada no se marca ni vencido ni próximo', () {
      const p = Producto(id: 4, nombre: 'Alcohol en gel', precio: 1);
      expect(p.vencido, isFalse);
      expect(p.proximoAVencer, isFalse);
      expect(p.diasParaVencer, isNull);
    });

    test('round-trip a JSON conserva la fecha de vencimiento y los campos de farmacia', () {
      final original = Producto(
        id: 5, nombre: 'Ibuprofeno', precio: 4, lote: 'LOT-2026-01',
        vencimiento: DateTime(2027, 3, 15), requiereReceta: true, principioActivo: 'Ibuprofeno 400mg',
      );
      final restaurado = Producto.fromJson(original.toJson());
      expect(restaurado.vencimiento, DateTime(2027, 3, 15));
      expect(restaurado.lote, 'LOT-2026-01');
      expect(restaurado.requiereReceta, isTrue);
      expect(restaurado.principioActivo, 'Ibuprofeno 400mg');
    });
  });
}
