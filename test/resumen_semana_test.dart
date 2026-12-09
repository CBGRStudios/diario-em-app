import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/checkin.dart';
import 'package:diario_em/data/resumen_semana.dart';

Checkin _c(String fecha, {int animo = 1, int fatiga = 1}) =>
    Checkin(fecha: fecha, animo: animo, fatiga: fatiga);

void main() {
  // Jueves 2026-12-03.
  final hoy = DateTime(2026, 12, 3);

  test('devuelve 7 días, de hace 6 a hoy, con sus iniciales', () {
    final r = resumenSemana(hoy, {});
    expect(r.dias.length, 7);
    expect(r.dias.first.fecha, '2026-11-27'); // hace 6 días
    expect(r.dias.last.fecha, '2026-12-03');
    expect(r.dias.last.esHoy, isTrue);
    expect(r.dias.last.inicial, 'J'); // jueves
    expect(r.registrados, 0);
  });

  test('marca los días con check-in y su ánimo', () {
    final r = resumenSemana(hoy, {
      '2026-12-01': _c('2026-12-01', animo: 2),
      '2026-12-03': _c('2026-12-03', animo: 0),
    });
    expect(r.registrados, 2);
    expect(r.dias.last.registrado, isTrue);
    expect(r.dias.last.checkin!.animo, 0);
  });

  test('la racha cuenta días seguidos terminando hoy', () {
    final r = resumenSemana(hoy, {
      '2026-12-01': _c('2026-12-01'),
      '2026-12-02': _c('2026-12-02'),
      '2026-12-03': _c('2026-12-03'),
    });
    expect(r.racha, 3);
  });

  test('un hueco hoy rompe la racha aunque ayer hubiera', () {
    final r = resumenSemana(hoy, {
      '2026-12-01': _c('2026-12-01'),
      '2026-12-02': _c('2026-12-02'),
    });
    expect(r.racha, 0); // hoy no hay check-in
  });

  test('un hueco intermedio corta la racha en el tramo final', () {
    final r = resumenSemana(hoy, {
      '2026-11-29': _c('2026-11-29'),
      '2026-12-02': _c('2026-12-02'),
      '2026-12-03': _c('2026-12-03'),
    });
    expect(r.racha, 2); // hoy y ayer; el 01 falta
  });
}
