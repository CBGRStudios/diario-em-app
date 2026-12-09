import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/correlacion.dart';

/// 12 días con ánimo, fatiga y un síntoma (calor) controlados.
List<DiaDato> _dias({
  required List<int> animo,
  required List<int> fatiga,
  List<int>? calor,
}) {
  return [
    for (var i = 0; i < fatiga.length; i++)
      DiaDato(
        fecha: '2026-11-${(i + 1).toString().padLeft(2, '0')}',
        animo: animo[i],
        fatiga: fatiga[i],
        sintomas: calor == null ? const {} : {'calor': calor[i]},
      ),
  ];
}

void main() {
  group('rangosPromedio', () {
    test('empates promediados', () {
      expect(rangosPromedio([10, 20, 20, 40]), [1, 2.5, 2.5, 4]);
    });
  });

  group('spearman', () {
    test('monótona creciente es 1', () {
      expect(spearman([1, 2, 3, 4, 5], [2, 4, 6, 8, 10]), closeTo(1.0, 1e-9));
    });
    test('monótona decreciente es -1', () {
      expect(spearman([1, 2, 3, 4, 5], [10, 8, 6, 4, 2]), closeTo(-1.0, 1e-9));
    });
    test('serie constante es null', () {
      expect(spearman([1, 2, 3, 4], [5, 5, 5, 5]), isNull);
    });
    test('menos de 3 pares es null', () {
      expect(spearman([1, 2], [1, 2]), isNull);
    });
  });

  group('detectarPatrones', () {
    final ciclo = [0, 1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3]; // 12 días

    test('calor y fatiga que suben juntos emiten el patrón de Uhthoff', () {
      final dias = _dias(
        animo: List.filled(12, 0), // constante → su par queda fuera
        fatiga: ciclo,
        calor: ciclo,
      );
      // nMin: 10 para probar la lógica de detección con 12 días; el suelo por
      // defecto (21) se cubre en los tests de analizarPatrones.
      final r = detectarPatrones(dias, nMin: 10);
      expect(r.length, 1);
      expect(r.single.frase.toLowerCase(), contains('calor'));
      expect(r.single.n, 12);
      expect(r.single.rho, greaterThan(0.5));
    });

    test('no emite nada por debajo del mínimo de días', () {
      final dias = _dias(
        animo: List.filled(9, 0),
        fatiga: ciclo.take(9).toList(),
        calor: ciclo.take(9).toList(),
      );
      expect(detectarPatrones(dias), isEmpty);
    });

    test('un signo sin frase no se reporta (calor negativo con fatiga)', () {
      // calor descendente frente a fatiga ascendente → rho negativo, y el par
      // calor-fatiga solo tiene lectura positiva: no se dice nada.
      final dias = _dias(
        animo: List.filled(12, 0),
        fatiga: ciclo,
        calor: ciclo.reversed.toList(),
      );
      expect(detectarPatrones(dias, nMin: 10), isEmpty);
    });

    test('fatiga alta con ánimo bajo emite la relación negativa', () {
      final fatiga = ciclo;
      final animo = [for (final f in fatiga) (2 - f).clamp(0, 2)];
      final r = detectarPatrones(_dias(animo: animo, fatiga: fatiga), nMin: 10);
      expect(r, isNotEmpty);
      expect(r.first.frase.toLowerCase(), contains('ánimo'));
      expect(r.first.rho, lessThan(0));
    });
  });

  group('analizarPatrones', () {
    test('pocos días: no hay datos suficientes', () {
      final r = analizarPatrones(_dias(
        animo: List.filled(9, 1),
        fatiga: List.filled(9, 1),
      ));
      expect(r.suficientesDatos, isFalse);
      expect(r.patrones, isEmpty);
    });

    test('bastantes días sin relación: suficientes pero sin patrones', () {
      // Todo constante → ninguna correlación definible. 24 días para superar
      // el suelo por defecto (21).
      final r = analizarPatrones(_dias(
        animo: List.filled(24, 1),
        fatiga: List.filled(24, 1),
      ));
      expect(r.suficientesDatos, isTrue);
      expect(r.patrones, isEmpty);
    });
  });
}
