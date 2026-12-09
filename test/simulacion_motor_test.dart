// Simulación «medir antes de construir» (SPEC §13): ¿es defendible el motor de
// correlación de Spearman con los pocos datos que registra un usuario real?
//
// Monte Carlo sobre el MOTOR REAL (`detectarPatrones`), con datos sintéticos
// realistas: escasos, discretizados 0–3, con muchos ceros (síntomas que la
// mayoría de días no aparecen). No es un test de aprobado/suspenso: imprime un
// informe. Semilla fija para que sea reproducible.
//
// Correr: flutter test test/simulacion_motor_test.dart

import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/correlacion.dart';

const int _trials = 2000;
const List<int> _ns = [10, 15, 20, 30, 45, 60];
const List<double> _umbrales = [0.5, 0.6, 0.7]; // rhoMin a comparar
const List<String> _sintomas = [
  'calor', 'vision_borrosa', 'debilidad', 'sueno', 'niebla', 'dolor',
];

int _muestra(Random r, List<double> pesos) {
  final x = r.nextDouble();
  var acum = 0.0;
  for (var i = 0; i < pesos.length; i++) {
    acum += pesos[i];
    if (x < acum) return i;
  }
  return pesos.length - 1;
}

// Marginales realistas (discretas, escasas).
const _wAnimo = [0.2, 0.5, 0.3]; // 0..2
const _wFatiga = [0.2, 0.35, 0.3, 0.15]; // 0..3
const _wSintoma = [0.6, 0.2, 0.13, 0.07]; // 0..3, la mayoría 0
const _wCalor = [0.4, 0.25, 0.2, 0.15]; // calor algo más presente

/// Un día SIN ninguna relación real: todo independiente.
DiaDato _diaNulo(Random r) {
  final s = <String, int>{};
  for (final c in _sintomas) {
    final v = _muestra(r, _wSintoma);
    if (v > 0) s[c] = v;
  }
  return DiaDato(
    fecha: '',
    animo: _muestra(r, _wAnimo),
    fatiga: _muestra(r, _wFatiga),
    sintomas: s,
  );
}

/// Un día donde el calor SÍ empuja la fatiga; [ruido] controla la fuerza.
/// El resto de síntomas son ruido independiente.
DiaDato _diaCalorFatiga(Random r, double ruido) {
  final calor = _muestra(r, _wCalor);
  final base = calor + (r.nextDouble() * 2 - 1) * ruido;
  final fatiga = base.round().clamp(0, 3);
  final s = <String, int>{};
  if (calor > 0) s['calor'] = calor;
  for (final c in _sintomas) {
    if (c == 'calor') continue;
    final v = _muestra(r, _wSintoma);
    if (v > 0) s[c] = v;
  }
  return DiaDato(
    fecha: '',
    animo: _muestra(r, _wAnimo),
    fatiga: fatiga,
    sintomas: s,
  );
}

List<DiaDato> _serie(Random r, int n, DiaDato Function(Random) gen) =>
    [for (var i = 0; i < n; i++) gen(r)];

String _pct(int x, int total) =>
    '${(100 * x / total).toStringAsFixed(1)}%'.padLeft(7);

void main() {
  test('Simulación del motor de correlación (informe, no aprobado/suspenso)', () {
    final r = Random(42);
    final buf = StringBuffer();
    buf.writeln('\n===== SIMULACIÓN DEL MOTOR DE CORRELACIÓN =====');
    buf.writeln('$_trials repeticiones por celda. Motor real (detectarPatrones).\n');

    // --- 1. FALSOS POSITIVOS: datos puro ruido, ¿emite algún patrón? ---
    buf.writeln('1) FALSOS POSITIVOS — % de veces que inventa ≥1 patrón con RUIDO puro');
    buf.writeln('   (6 síntomas + fatiga + ánimo, todo independiente; se prueban 8 pares)');
    buf.write('   N\\rhoMin'.padRight(12));
    for (final u in _umbrales) {
      buf.write('   ρ≥$u');
    }
    buf.writeln();
    for (final n in _ns) {
      buf.write('   N=$n'.padRight(12));
      for (final u in _umbrales) {
        var emitio = 0;
        for (var t = 0; t < _trials; t++) {
          final dias = _serie(r, n, _diaNulo);
          // nMin bajo a propósito: aquí medimos el efecto del umbral por N,
          // independientemente del suelo que use la app por defecto.
          if (detectarPatrones(dias, nMin: 3, rhoMin: u).isNotEmpty) emitio++;
        }
        buf.write(_pct(emitio, _trials));
      }
      buf.writeln();
    }

    // --- 2. POTENCIA: relación real fuerte calor→fatiga, ¿la detecta? ---
    buf.writeln('\n2) POTENCIA — % de veces que detecta la relación calor↔fatiga');
    for (final escenario in [
      ('FUERTE (ruido=0.6)', 0.6),
      ('MODERADA (ruido=1.2)', 1.2),
      ('DÉBIL (ruido=2.0)', 2.0),
    ]) {
      // Caracteriza el tamaño real del efecto (Spearman medio con N grande).
      var suma = 0.0;
      var cuenta = 0;
      for (var t = 0; t < 400; t++) {
        final dias = _serie(r, 200, (rr) => _diaCalorFatiga(rr, escenario.$2));
        final rho = spearman(
          [for (final d in dias) d.valor('sint:calor')!],
          [for (final d in dias) d.valor('fatiga')!],
        );
        if (rho != null) {
          suma += rho;
          cuenta++;
        }
      }
      final rhoMedio = cuenta == 0 ? 0.0 : suma / cuenta;
      buf.writeln(
          '   ${escenario.$1}  (Spearman real ≈ ${rhoMedio.toStringAsFixed(2)})');
      buf.write('   N\\rhoMin'.padRight(12));
      for (final u in _umbrales) {
        buf.write('   ρ≥$u');
      }
      buf.writeln();
      for (final n in _ns) {
        buf.write('   N=$n'.padRight(12));
        for (final u in _umbrales) {
          var detecto = 0;
          for (var t = 0; t < _trials; t++) {
            final dias = _serie(r, n, (rr) => _diaCalorFatiga(rr, escenario.$2));
            final pats = detectarPatrones(dias, nMin: 3, rhoMin: u);
            if (pats.any((p) => p.frase.toLowerCase().contains('calor'))) {
              detecto++;
            }
          }
          buf.write(_pct(detecto, _trials));
        }
        buf.writeln();
      }
    }

    buf.writeln('\n===== FIN =====\n');
    // ignore: avoid_print
    print(buf.toString());
    expect(true, isTrue);
  });
}
