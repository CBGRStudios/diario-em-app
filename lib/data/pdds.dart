/// Escala PDDS (Patient Determined Disease Steps): autoevaluación de la
/// discapacidad en EM que hace la propia persona, en 9 niveles del 0 (normal)
/// al 8 (encamado), apoyada sobre todo en la capacidad de caminar. Se
/// correlaciona bien con la EDSS que mide el neurólogo, pero no es idéntica ni
/// sustituye su valoración: aquí sirve para ver la propia evolución y llevarla
/// a la consulta.
///
/// Las etiquetas de los niveles son las de la escala original
/// (Hohol/Learmonth et al.); las descripciones en español son una redacción
/// funcional propia de cada nivel, no la traducción literal del instrumento.
library;

/// Etiqueta corta de cada nivel (índice 0..8).
const List<String> pddsEtiquetas = [
  'Normal',
  'Discapacidad leve',
  'Discapacidad moderada',
  'Dificultad para caminar',
  'Bastón ocasional',
  'Bastón constante',
  'Apoyo en ambos lados',
  'Silla de ruedas',
  'Encamado',
];

/// Descripción en primera persona de cada nivel (índice 0..8).
const List<String> pddsDescripciones = [
  'Sin síntomas o solo molestias leves (por ejemplo, sensitivas) que no me '
      'limitan la actividad.',
  'Tengo algunos síntomas de la EM, pero no me limitan la actividad.',
  'Los síntomas me limitan algunas actividades, pero camino sin problema.',
  'La EM me dificulta caminar, pero todavía no necesito bastón ni apoyo.',
  'Uso bastón o apoyo para caminar, sobre todo fuera de casa o en distancias '
      'largas.',
  'Necesito bastón o apoyo para casi todo, también en distancias cortas.',
  'Necesito apoyo a ambos lados (dos bastones, muletas o andador) para '
      'caminar.',
  'Me desplazo sobre todo en silla de ruedas o scooter; solo doy unos pasos.',
  'Paso la mayor parte del día en cama.',
];

/// Nivel máximo de la escala.
const int pddsMax = 8;

class Pdds {
  /// Fecha en que se registró (ISO `YYYY-MM-DD`).
  final String fecha;

  /// Nivel 0..8.
  final int nivel;

  /// Nota opcional de la persona.
  final String? nota;

  const Pdds({required this.fecha, required this.nivel, this.nota});

  /// Etiqueta del nivel, protegida contra valores fuera de rango.
  String get etiqueta => pddsEtiquetas[nivel.clamp(0, pddsMax)];

  Pdds copiarCon({int? nivel, String? nota}) => Pdds(
        fecha: fecha,
        nivel: nivel ?? this.nivel,
        nota: nota ?? this.nota,
      );

  Map<String, Object?> toMap() => {
        'fecha': fecha,
        'nivel': nivel,
        'nota': (nota != null && nota!.trim().isNotEmpty) ? nota!.trim() : null,
      };

  factory Pdds.fromMap(Map<String, Object?> m) => Pdds(
        fecha: m['fecha'] as String,
        nivel: m['nivel'] as int,
        nota: m['nota'] as String?,
      );
}
