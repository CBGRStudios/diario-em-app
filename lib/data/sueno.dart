/// Registro de sueño de una noche: a qué hora te acuestas y te levantas, y
/// cuántos despertares. Se guarda en el dispositivo. Una noche por fecha.
///
/// La noche se identifica por su fecha (`YYYY-MM-DD`): la del día en que
/// empieza (la tarde/noche). Acostado y levantado se guardan como fecha-hora
/// ISO completas, así la duración sale aunque se cruce la medianoche.
library;

class Sueno {
  final String fecha; // noche, ISO date
  final String? acostado; // ISO datetime
  final String? levantado; // ISO datetime
  final int despertares;

  const Sueno({
    required this.fecha,
    this.acostado,
    this.levantado,
    this.despertares = 0,
  });

  DateTime? get horaAcostado =>
      acostado == null ? null : DateTime.parse(acostado!);
  DateTime? get horaLevantado =>
      levantado == null ? null : DateTime.parse(levantado!);

  /// Duración dormida, o null si falta alguna hora o el orden no tiene sentido
  /// (levantado antes que acostado).
  Duration? get duracion {
    final a = horaAcostado, l = horaLevantado;
    if (a == null || l == null) return null;
    final d = l.difference(a);
    return d.isNegative ? null : d;
  }

  bool get completa => acostado != null && levantado != null;

  Sueno copiarCon({
    String? acostado,
    String? levantado,
    int? despertares,
  }) =>
      Sueno(
        fecha: fecha,
        acostado: acostado ?? this.acostado,
        levantado: levantado ?? this.levantado,
        despertares: despertares ?? this.despertares,
      );

  Map<String, Object?> toMap() => {
        'fecha': fecha,
        'acostado': acostado,
        'levantado': levantado,
        'despertares': despertares,
      };

  factory Sueno.fromMap(Map<String, Object?> m) => Sueno(
        fecha: m['fecha'] as String,
        acostado: m['acostado'] as String?,
        levantado: m['levantado'] as String?,
        despertares: (m['despertares'] as int?) ?? 0,
      );

  /// Fecha de la noche a la que pertenece un instante: antes del mediodía
  /// cuenta como la noche anterior (te has levantado de la noche de ayer); del
  /// mediodía en adelante, la de hoy. Puro y testeable.
  static String nocheDe(DateTime t) {
    final base = t.hour < 12 ? t.subtract(const Duration(days: 1)) : t;
    return isoFecha(base);
  }

  static String isoFecha(DateTime d) {
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${dos(d.month)}-${dos(d.day)}';
  }

  static String isoDateTime(DateTime d) {
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${isoFecha(d)}T${dos(d.hour)}:${dos(d.minute)}';
  }

  /// Valoración de esta noche a partir de sus horas y despertares. null si no
  /// hay duración (faltan las dos horas).
  CalidadSueno? get calidad =>
      valorarSueno(duracion?.inMinutes.toDouble(), despertares);
}

/// Valoración orientativa del descanso. No es un juicio médico: solo combina
/// las horas dormidas y los despertares para dar una lectura rápida.
enum CalidadSueno {
  malo('Mal descanso'),
  justo('Descanso justo'),
  aceptable('Descanso aceptable'),
  bueno('Buen descanso');

  const CalidadSueno(this.etiqueta);
  final String etiqueta;
}

/// Puntos por duración (0..3): el óptimo está en 7-9 h; menos de 5 h o más de
/// 10 h puntúan bajo.
int _puntosDuracion(double minutos) {
  final h = minutos / 60;
  if (h < 5) return 0;
  if (h < 6) return 1;
  if (h < 7) return 2;
  if (h <= 9) return 3;
  if (h <= 10) return 2;
  return 1;
}

/// Puntos por despertares (0..3): 0-1 bien; a partir de 4, mal.
int _puntosDespertares(num despertares) {
  if (despertares <= 1) return 3;
  if (despertares <= 2) return 2;
  if (despertares <= 3) return 1;
  return 0;
}

/// Valora el descanso combinando duración (en minutos) y despertares. Pura y
/// determinista. Devuelve null si no hay duración. Sirve para una noche o para
/// las medias de un periodo.
CalidadSueno? valorarSueno(double? minutos, num despertares) {
  if (minutos == null) return null;
  final s = _puntosDuracion(minutos) + _puntosDespertares(despertares);
  if (s >= 5) return CalidadSueno.bueno;
  if (s >= 3) return CalidadSueno.aceptable;
  if (s >= 2) return CalidadSueno.justo;
  return CalidadSueno.malo;
}

/// Tope de la gráfica de sueño: 12 horas en minutos.
const int maxMinutosGrafica = 12 * 60;

/// Serie de minutos dormidos por noche para la mini-gráfica, en orden
/// cronológico (de más antigua a más reciente). Recibe las noches tal como las
/// da la base (más reciente primero), descarta las que no tienen duración y se
/// queda con las últimas [maximoNoches]. Pura y testeable.
List<int> serieMinutosSueno(List<Sueno> nochesDescendentes,
    {int maximoNoches = 14}) {
  final conDuracion = nochesDescendentes
      .where((s) => s.duracion != null)
      .take(maximoNoches)
      .toList();
  return conDuracion.reversed.map((s) => s.duracion!.inMinutes).toList();
}
