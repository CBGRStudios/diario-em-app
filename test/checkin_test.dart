import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/checkin.dart';

void main() {
  test('hoyIso formatea con cero a la izquierda', () {
    expect(Checkin.hoyIso(DateTime(2026, 1, 5)), '2026-01-05');
    expect(Checkin.hoyIso(DateTime(2026, 12, 31)), '2026-12-31');
  });

  test('toMap/fromMap conservan los datos', () {
    const c = Checkin(fecha: '2026-12-02', animo: 2, fatiga: 1, nota: 'buen día');
    final r = Checkin.fromMap(c.toMap());
    expect(r.fecha, c.fecha);
    expect(r.animo, c.animo);
    expect(r.fatiga, c.fatiga);
    expect(r.nota, c.nota);
  });

  test('la nota puede ser nula', () {
    const c = Checkin(fecha: '2026-12-02', animo: 0, fatiga: 3);
    expect(Checkin.fromMap(c.toMap()).nota, isNull);
  });
}
