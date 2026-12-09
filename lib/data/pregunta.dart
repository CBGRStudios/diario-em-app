/// Una pregunta o duda que la persona quiere llevar a la consulta. Se van
/// acumulando entre visitas y se marcan como resueltas cuando se responden.
/// Todo se guarda en el dispositivo.
library;

class Pregunta {
  final int? id;
  final String texto;

  /// Fecha en que se apuntó (ISO `YYYY-MM-DD`).
  final String creada;
  final bool resuelta;

  /// Fecha en que se marcó como resuelta (ISO), o null si sigue pendiente.
  final String? resueltaEn;

  const Pregunta({
    this.id,
    required this.texto,
    required this.creada,
    this.resuelta = false,
    this.resueltaEn,
  });

  Pregunta copiarCon({
    int? id,
    String? texto,
    String? creada,
    bool? resuelta,
    String? resueltaEn,
  }) =>
      Pregunta(
        id: id ?? this.id,
        texto: texto ?? this.texto,
        creada: creada ?? this.creada,
        resuelta: resuelta ?? this.resuelta,
        resueltaEn: resuelta == false ? null : (resueltaEn ?? this.resueltaEn),
      );

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'texto': texto,
        'creada': creada,
        'resuelta': resuelta ? 1 : 0,
        'resuelta_en': resueltaEn,
      };

  factory Pregunta.fromMap(Map<String, Object?> m) => Pregunta(
        id: m['id'] as int?,
        texto: m['texto'] as String,
        creada: m['creada'] as String,
        resuelta: (m['resuelta'] as int? ?? 0) == 1,
        resueltaEn: m['resuelta_en'] as String?,
      );
}
