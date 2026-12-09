/// Una cita médica (neurólogo, rehabilitación, analítica, resonancia…). Se
/// guarda en el dispositivo. Si se sincroniza con el calendario de Android,
/// se guarda también el id del evento y el del calendario, para poder
/// editarlo o borrarlo allí después.
library;

class Cita {
  final int? id;

  /// Fecha y hora de la cita, en ISO-8601 local (sin zona). Se guarda como
  /// texto para ordenar y filtrar sin depender de la zona del dispositivo.
  final String cuando;
  final String titulo;
  final String? lugar;
  final String? nota;

  /// Id del evento en el calendario de Android, si se sincronizó. null si la
  /// cita vive solo en la app.
  final String? eventoId;

  /// Id del calendario donde está el evento (necesario para borrarlo).
  final String? calendarioId;

  const Cita({
    this.id,
    required this.cuando,
    required this.titulo,
    this.lugar,
    this.nota,
    this.eventoId,
    this.calendarioId,
  });

  DateTime get fechaHora => DateTime.parse(cuando);

  bool get sincronizada => eventoId != null;

  /// Formatea un [DateTime] como ISO local a minutos: `YYYY-MM-DDTHH:mm`.
  static String isoDe(DateTime d) {
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${dos(d.month)}-${dos(d.day)}T${dos(d.hour)}:${dos(d.minute)}';
  }

  Cita copiarCon({
    int? id,
    String? cuando,
    String? titulo,
    String? lugar,
    String? nota,
    String? eventoId,
    String? calendarioId,
  }) =>
      Cita(
        id: id ?? this.id,
        cuando: cuando ?? this.cuando,
        titulo: titulo ?? this.titulo,
        lugar: lugar ?? this.lugar,
        nota: nota ?? this.nota,
        eventoId: eventoId ?? this.eventoId,
        calendarioId: calendarioId ?? this.calendarioId,
      );

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'cuando': cuando,
        'titulo': titulo,
        'lugar': lugar,
        'nota': nota,
        'evento_id': eventoId,
        'calendario_id': calendarioId,
      };

  factory Cita.fromMap(Map<String, Object?> m) => Cita(
        id: m['id'] as int?,
        cuando: m['cuando'] as String,
        titulo: m['titulo'] as String,
        lugar: m['lugar'] as String?,
        nota: m['nota'] as String?,
        eventoId: m['evento_id'] as String?,
        calendarioId: m['calendario_id'] as String?,
      );
}
