import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/ui/mini_grafica.dart';

void main() {
  test('normaliza 0..maximo a 0..1', () {
    expect(normalizaSerie([0, 3], 3), [0.0, 1.0]);
    expect(normalizaSerie([1, 2], 2), [0.5, 1.0]);
  });

  test('recorta valores fuera de rango', () {
    expect(normalizaSerie([-1, 5], 3), [0.0, 1.0]);
  });

  test('maximo 0 devuelve ceros', () {
    expect(normalizaSerie([1, 2, 3], 0), [0.0, 0.0, 0.0]);
  });

  test('serie vacía devuelve lista vacía', () {
    expect(normalizaSerie([], 3), isEmpty);
  });
}
