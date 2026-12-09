import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/historial.dart';

void main() {
  const fechas = ['2026-11-01', '2026-11-02', '2026-11-03'];

  test('solo salen los síntomas con algún registro, en orden de catálogo', () {
    final series = seriesSintomas(fechas, {
      '2026-11-01': {'calor': 2},
      '2026-11-03': {'calor': 1, 'dolor': 3},
    });
    // 'dolor' va antes que 'calor' en el catálogo.
    expect(series.map((s) => s.clave).toList(), ['dolor', 'calor']);
    expect(series[0].intensidades, [0, 0, 3]); // dolor
    expect(series[1].intensidades, [2, 0, 1]); // calor
    expect(series[1].etiqueta, 'Sensibilidad al calor');
  });

  test('un síntoma en una fecha fuera del eje no cuenta', () {
    final series = seriesSintomas(fechas, {
      '2026-12-31': {'hormigueo': 3},
    });
    expect(series, isEmpty);
  });

  test('sin síntomas, lista vacía', () {
    expect(seriesSintomas(fechas, const {}), isEmpty);
  });
}
