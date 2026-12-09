/// Motor de correlación local y determinista (SPEC §7). No usa ningún LLM:
/// mismo dato → misma frase, con el «N de X días» detrás. Solo señala
/// **posibles relaciones** en los datos de la persona, nunca causas, y nunca
/// afirma nada por debajo del umbral.
///
/// Método: correlación de Spearman (rangos) entre pares de variables diarias
/// elegidos a mano por tener sentido clínico en EM (el calor como variable de
/// primera clase, fenómeno de Uhthoff). Se exige un mínimo de días y un
/// |rho| mínimo; por debajo, no se dice nada.
///
/// Decisión de modelado (a validar, regla 1): la unidad es **un día con
/// check-in**; en esos días, un síntoma sin registro cuenta como 0 (ausente).
/// Es una suposición explícita —no abrir la pantalla de síntomas se trata como
/// «sin síntoma notable»— y es lo que habría que contrastar con uso real.
library;

import 'dart:math';

/// Un día con su check-in y los síntomas registrados ese día.
class DiaDato {
  final String fecha;
  final int animo; // 0..2
  final int fatiga; // 0..3
  final Map<String, int> sintomas; // clave -> intensidad 1..3

  const DiaDato({
    required this.fecha,
    required this.animo,
    required this.fatiga,
    this.sintomas = const {},
  });

  /// Valor de una variable en este día. `animo`, `fatiga` o `sint:<clave>`
  /// (un síntoma sin registro vale 0). Devuelve null si la variable no existe.
  double? valor(String variable) {
    switch (variable) {
      case 'animo':
        return animo.toDouble();
      case 'fatiga':
        return fatiga.toDouble();
      default:
        if (variable.startsWith('sint:')) {
          return (sintomas[variable.substring(5)] ?? 0).toDouble();
        }
        return null;
    }
  }
}

/// Un par de variables candidato a relación, con la frase para cada signo.
/// Una frase vacía significa que ese signo no se reporta (no tiene lectura
/// útil); así se evita afirmar lo que no interesa.
class ParCandidato {
  final String a;
  final String b;
  final String frasePositiva;
  final String fraseNegativa;

  const ParCandidato(
    this.a,
    this.b, {
    this.frasePositiva = '',
    this.fraseNegativa = '',
  });
}

/// Pares con sentido clínico en EM. El calor (Uhthoff) es protagonista.
const List<ParCandidato> paresCandidatos = [
  ParCandidato('sint:calor', 'fatiga',
      frasePositiva: 'Tus días de más sensibilidad al calor coinciden con más fatiga.'),
  ParCandidato('sint:calor', 'sint:vision_borrosa',
      frasePositiva: 'El calor y tu visión borrosa tienden a aparecer juntos.'),
  ParCandidato('sint:calor', 'sint:debilidad',
      frasePositiva: 'El calor coincide con más debilidad muscular.'),
  ParCandidato('sint:sueno', 'fatiga',
      frasePositiva: 'Las noches de peor sueño van seguidas de más fatiga.'),
  ParCandidato('sint:sueno', 'sint:niebla',
      frasePositiva: 'Peor sueño coincide con más niebla mental.'),
  ParCandidato('sint:niebla', 'fatiga',
      frasePositiva: 'Tu niebla mental y tu fatiga suben a la vez.'),
  ParCandidato('fatiga', 'animo',
      fraseNegativa: 'Los días de más fatiga, tu ánimo tiende a estar más bajo.'),
  ParCandidato('sint:dolor', 'animo',
      fraseNegativa: 'Los días de más dolor, tu ánimo tiende a estar más bajo.'),
];

/// Una relación detectada, lista para enseñar.
class Patron {
  final String frase;
  final double rho; // -1..1
  final int n; // días emparejados en que se calculó

  const Patron({required this.frase, required this.rho, required this.n});

  /// Lectura cualitativa de la fuerza, sin dar a entender precisión que no hay.
  bool get fuerte => rho.abs() >= 0.7;
}

/// Resultado del análisis de una ventana: cuántos días hay, el mínimo exigido
/// y los patrones que han superado el umbral.
class ResultadoPatrones {
  final int diasConCheckin;
  final int nMin;
  final List<Patron> patrones;

  const ResultadoPatrones({
    required this.diasConCheckin,
    required this.nMin,
    required this.patrones,
  });

  bool get suficientesDatos => diasConCheckin >= nMin;
}

/// Rangos promedio (1..n), con los empates promediados.
List<double> rangosPromedio(List<double> xs) {
  final n = xs.length;
  final idx = List<int>.generate(n, (i) => i)
    ..sort((a, b) => xs[a].compareTo(xs[b]));
  final rangos = List<double>.filled(n, 0);
  var i = 0;
  while (i < n) {
    var j = i;
    while (j + 1 < n && xs[idx[j + 1]] == xs[idx[i]]) {
      j++;
    }
    final rango = (i + j) / 2.0 + 1; // media de posiciones, base 1
    for (var k = i; k <= j; k++) {
      rangos[idx[k]] = rango;
    }
    i = j + 1;
  }
  return rangos;
}

/// Pearson entre dos series, o null si alguna es constante.
double? pearson(List<double> xs, List<double> ys) {
  final n = xs.length;
  var mx = 0.0, my = 0.0;
  for (var i = 0; i < n; i++) {
    mx += xs[i];
    my += ys[i];
  }
  mx /= n;
  my /= n;
  var sxy = 0.0, sxx = 0.0, syy = 0.0;
  for (var i = 0; i < n; i++) {
    final dx = xs[i] - mx, dy = ys[i] - my;
    sxy += dx * dy;
    sxx += dx * dx;
    syy += dy * dy;
  }
  if (sxx == 0 || syy == 0) return null;
  return sxy / sqrt(sxx * syy);
}

/// Correlación de Spearman, o null si hay menos de 3 pares o alguna serie es
/// constante (sin varianza no hay relación que medir).
double? spearman(List<double> xs, List<double> ys) {
  if (xs.length != ys.length || xs.length < 3) return null;
  return pearson(rangosPromedio(xs), rangosPromedio(ys));
}

/// Detecta patrones sobre los días dados. Puro y determinista. Solo emite lo
/// que supera [nMin] días emparejados y [rhoMin] de |rho|, ordenado de más
/// fuerte a menos y recortado a [maximo].
/// Umbrales por defecto, elegidos **midiendo antes de construir** (SPEC §13,
/// ver `test/simulacion_motor_test.dart`): con 8 pares candidatos y datos
/// escasos, un suelo de 10 días y |rho| 0.5 inventaba un patrón ~44 % de las
/// veces con puro ruido. Con 21 días (tres semanas) y |rho| 0.6 el falso
/// positivo baja a ~2-3 % en el suelo y <0.5 % con más datos, conservando
/// potencia de sobra para efectos reales (Uhthoff y similares).
const int nMinPorDefecto = 21;
const double rhoMinPorDefecto = 0.6;

List<Patron> detectarPatrones(
  List<DiaDato> dias, {
  int nMin = nMinPorDefecto,
  double rhoMin = rhoMinPorDefecto,
  int maximo = 3,
}) {
  final patrones = <Patron>[];
  for (final par in paresCandidatos) {
    final xs = <double>[];
    final ys = <double>[];
    for (final d in dias) {
      final va = d.valor(par.a);
      final vb = d.valor(par.b);
      if (va != null && vb != null) {
        xs.add(va);
        ys.add(vb);
      }
    }
    if (xs.length < nMin) continue;
    final rho = spearman(xs, ys);
    if (rho == null || rho.abs() < rhoMin) continue;
    final frase = rho >= 0 ? par.frasePositiva : par.fraseNegativa;
    if (frase.isEmpty) continue; // ese signo no se reporta
    patrones.add(Patron(frase: frase, rho: rho, n: xs.length));
  }
  patrones.sort((a, b) => b.rho.abs().compareTo(a.rho.abs()));
  return patrones.take(maximo).toList();
}

/// Envoltorio que además dice si hay datos suficientes, para que la UI pueda
/// distinguir «faltan días» de «no hay relaciones claras».
ResultadoPatrones analizarPatrones(
  List<DiaDato> dias, {
  int nMin = nMinPorDefecto,
  double rhoMin = rhoMinPorDefecto,
}) {
  final patrones = dias.length < nMin
      ? const <Patron>[]
      : detectarPatrones(dias, nMin: nMin, rhoMin: rhoMin);
  return ResultadoPatrones(
    diasConCheckin: dias.length,
    nMin: nMin,
    patrones: patrones,
  );
}
