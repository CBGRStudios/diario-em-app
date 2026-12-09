/// Escala MFIS-5 (Modified Fatigue Impact Scale, versión de 5 ítems): mide el
/// impacto de la fatiga en las últimas 4 semanas. Suma de 5 ítems (0..4 cada
/// uno) → total 0..20; a mayor puntuación, mayor impacto de la fatiga.
///
/// Los 5 ítems son los números 1, 9, 10, 17 y 19 del MFIS de 21 ítems (fuente:
/// instrumento MFIS, Consortium of MS Centers / National MS Society). El texto
/// en español es una traducción fiel del original en inglés; no es la
/// redacción exacta de la validación española (Meca-Lallana et al., 2019), así
/// que se ofrece como herramienta orientativa para llevar a la consulta, no
/// como diagnóstico. El MFIS-5 no tiene puntos de corte oficiales: se usa su
/// número y su evolución en el tiempo.
library;

/// Enunciado que encabeza el cuestionario.
const String mfis5Enunciado =
    'Por tu fatiga durante las últimas 4 semanas, ¿con qué frecuencia…';

/// Los 5 ítems, en el orden en que se guardan (1, 9, 10, 17, 19 del MFIS).
const List<String> mfis5Items = [
  'has estado menos alerta?',
  'has tenido limitada tu capacidad de hacer cosas fuera de casa?',
  'te ha costado mantener el esfuerzo físico durante periodos largos?',
  'has sido menos capaz de completar tareas que requieren esfuerzo físico?',
  'te ha costado concentrarte?',
];

/// Etiquetas de respuesta (índice 0..4).
const List<String> mfis5Respuestas = [
  'Nunca',
  'Pocas veces',
  'A veces',
  'A menudo',
  'Casi siempre',
];

/// Puntuación máxima del MFIS-5.
const int mfis5Max = 20;

class Mfis5 {
  /// Fecha en que se rellenó (ISO `YYYY-MM-DD`).
  final String fecha;

  /// Respuestas (5 valores 0..4) en el orden de [mfis5Items].
  final List<int> valores;

  const Mfis5({required this.fecha, required this.valores});

  /// Total 0..20.
  int get total => valores.fold(0, (a, b) => a + b);

  Map<String, Object?> toMap() => {
        'fecha': fecha,
        'p1': valores[0],
        'p2': valores[1],
        'p3': valores[2],
        'p4': valores[3],
        'p5': valores[4],
        'total': total,
      };

  factory Mfis5.fromMap(Map<String, Object?> m) => Mfis5(
        fecha: m['fecha'] as String,
        valores: [
          m['p1'] as int,
          m['p2'] as int,
          m['p3'] as int,
          m['p4'] as int,
          m['p5'] as int,
        ],
      );
}
