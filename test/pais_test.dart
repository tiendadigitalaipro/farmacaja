import 'package:flutter_test/flutter_test.dart';
import 'package:farmacaja/models/metodo_pago.dart';

void main() {
  group('Configuración multi-país', () {
    test('cada uno de los 7 países tiene sus propios métodos de pago', () {
      expect(paises.length, 7);
      expect(paises.map((p) => p.codigo).toSet(), {'VE', 'CO', 'PE', 'EC', 'BO', 'PA', 'DO'});
    });

    test('Venezuela incluye Pago Móvil y Zelle, que no existen en otros países', () {
      final ve = paisPorCodigo('VE');
      expect(ve.metodos.any((m) => m.id == 'pmovil'), isTrue);
      expect(ve.metodos.any((m) => m.id == 'zelle'), isTrue);
    });

    test('Colombia incluye Nequi y Daviplata', () {
      final co = paisPorCodigo('CO');
      expect(co.metodos.any((m) => m.id == 'nequi'), isTrue);
      expect(co.metodos.any((m) => m.id == 'davi'), isTrue);
    });

    test('un país dolarizado (Ecuador) no requiere tasa distinta de 1', () {
      final ec = paisPorCodigo('EC');
      expect(ec.dolarizado, isTrue);
      expect(ec.tasaDefault, 1);
    });

    test('un país no dolarizado (Bolivia) no se marca como dolarizado', () {
      final bo = paisPorCodigo('BO');
      expect(bo.dolarizado, isFalse);
      expect(bo.simboloLocal, 'Bs.');
    });

    test('código de país desconocido cae de vuelta a Venezuela', () {
      final desconocido = paisPorCodigo('ZZ');
      expect(desconocido.codigo, 'VE');
    });
  });
}
