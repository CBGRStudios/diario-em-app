/// Seguimiento de síntomas de vejiga e intestino, frecuentes en EM y poco
/// preguntados en consulta. Un registro por día: una intensidad para la vejiga
/// y otra para el intestino (0 sin molestias … 3 marcado), con nota opcional.
/// Todo se guarda en el dispositivo.
library;

/// Escala de intensidad (índice 0..3) para vejiga e intestino.
const List<String> escalaVb = [
  'Sin molestias',
  'Leve',
  'Moderado',
  'Marcado',
];

/// Tope de la escala (para gráficas y validación).
const int maxVb = 3;

class SintomaVb {
  /// Día del registro (ISO `YYYY-MM-DD`). Uno por fecha.
  final String fecha;

  /// Molestia urinaria (0..3).
  final int vejiga;

  /// Molestia intestinal (0..3).
  final int intestino;
  final String? nota;

  const SintomaVb({
    required this.fecha,
    this.vejiga = 0,
    this.intestino = 0,
    this.nota,
  });

  /// No hay nada que guardar: sin molestias en ninguno y sin nota.
  bool get vacio =>
      vejiga == 0 && intestino == 0 && (nota == null || nota!.trim().isEmpty);

  SintomaVb copiarCon({int? vejiga, int? intestino, String? nota}) => SintomaVb(
        fecha: fecha,
        vejiga: vejiga ?? this.vejiga,
        intestino: intestino ?? this.intestino,
        nota: nota ?? this.nota,
      );

  Map<String, Object?> toMap() => {
        'fecha': fecha,
        'vejiga': vejiga,
        'intestino': intestino,
        'nota': nota,
      };

  factory SintomaVb.fromMap(Map<String, Object?> m) => SintomaVb(
        fecha: m['fecha'] as String,
        vejiga: (m['vejiga'] as int?) ?? 0,
        intestino: (m['intestino'] as int?) ?? 0,
        nota: m['nota'] as String?,
      );
}
