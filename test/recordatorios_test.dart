import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/notificaciones/recordatorios.dart';

void main() {
  group('proximaDiaria', () {
    test('hoy si la hora aún no ha pasado', () {
      expect(proximaDiaria(DateTime(2026, 12, 2, 8, 0), 9, 30),
          DateTime(2026, 12, 2, 9, 30));
    });
    test('mañana si la hora ya pasó', () {
      expect(proximaDiaria(DateTime(2026, 12, 2, 10, 0), 9, 30),
          DateTime(2026, 12, 3, 9, 30));
    });
    test('si es justo la hora, va a mañana (no al instante)', () {
      expect(proximaDiaria(DateTime(2026, 12, 2, 9, 30), 9, 30),
          DateTime(2026, 12, 3, 9, 30));
    });
  });

  group('horaIso / parseHora', () {
    test('formatea con ceros a la izquierda', () {
      expect(horaIso(9, 5), '09:05');
    });
    test('ida y vuelta', () {
      expect(parseHora('07:45'), (7, 45));
    });
    test('horas inválidas devuelven null', () {
      expect(parseHora('25:00'), isNull);
      expect(parseHora('10:70'), isNull);
      expect(parseHora('abc'), isNull);
      expect(parseHora(null), isNull);
    });
  });
}
