/// Un check-in diario: el registro de 1 toque de la pantalla «Hoy».
///
/// [fecha] es la clave: un check-in por día (formato ISO `YYYY-MM-DD`, en
/// hora local). [animo] es 0 mal · 1 regular · 2 bien. [fatiga] va de 0
/// (ninguna) a 3 (mucha). [nota] es texto libre opcional.
class Checkin {
  final String fecha;
  final int animo;
  final int fatiga;
  final String? nota;

  const Checkin({
    required this.fecha,
    required this.animo,
    required this.fatiga,
    this.nota,
  });

  /// Etiquetas de [animo] (índice 0..2) y su emoji.
  static const List<String> animoLabels = ['Mal', 'Regular', 'Bien'];
  static const List<String> animoEmoji = ['😣', '😐', '🙂'];

  /// Etiquetas de [fatiga] (índice 0..3).
  static const List<String> fatigaLabels = ['Nada', 'Poca', 'Media', 'Mucha'];

  /// Fecha de hoy en formato ISO `YYYY-MM-DD` (hora local).
  static String hoyIso([DateTime? ahora]) {
    final d = ahora ?? DateTime.now();
    final mes = d.month.toString().padLeft(2, '0');
    final dia = d.day.toString().padLeft(2, '0');
    return '${d.year}-$mes-$dia';
  }

  Checkin copyWith({int? animo, int? fatiga, String? nota}) => Checkin(
        fecha: fecha,
        animo: animo ?? this.animo,
        fatiga: fatiga ?? this.fatiga,
        nota: nota ?? this.nota,
      );

  Map<String, Object?> toMap() => {
        'fecha': fecha,
        'animo': animo,
        'fatiga': fatiga,
        'nota': nota,
      };

  factory Checkin.fromMap(Map<String, Object?> m) => Checkin(
        fecha: m['fecha'] as String,
        animo: m['animo'] as int,
        fatiga: m['fatiga'] as int,
        nota: m['nota'] as String?,
      );
}
