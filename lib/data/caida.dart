/// Registro de caídas y tropiezos. En la EM son frecuentes (problemas de
/// equilibrio, fuerza o fatiga) y fáciles de olvidar entre visitas; llevar la
/// cuenta —y si hubo lesión— ayuda al neurólogo a valorar el riesgo. Cada
/// caída es un evento con su fecha; puede haber varias el mismo día. Todo se
/// guarda en el dispositivo.
library;

/// Circunstancias habituales de una caída en EM (clave → etiqueta). Se guarda
/// la clave; el orden es el de aparición en la lista.
const Map<String, String> circunstanciasCaida = {
  'equilibrio': 'Pérdida de equilibrio',
  'pierna': 'Fallo o debilidad en una pierna',
  'tropiezo': 'Tropiezo con un obstáculo',
  'mareo': 'Mareo o vértigo',
  'fatiga': 'Cansancio o debilidad',
  'otro': 'Otra causa',
};

/// Etiqueta legible de una circunstancia (o «Sin especificar» si es null).
String etiquetaCircunstancia(String? clave) =>
    clave == null ? 'Sin especificar' : (circunstanciasCaida[clave] ?? clave);

class Caida {
  final int? id;

  /// Fecha de la caída (ISO `YYYY-MM-DD`).
  final String fecha;

  /// Si la caída provocó una lesión (golpe, herida, fractura…).
  final bool lesion;

  /// Clave de la circunstancia (una de [circunstanciasCaida]), o null.
  final String? circunstancia;

  final String? nota;

  const Caida({
    this.id,
    required this.fecha,
    this.lesion = false,
    this.circunstancia,
    this.nota,
  });

  /// Etiqueta legible de la circunstancia.
  String get etiquetaCausa => etiquetaCircunstancia(circunstancia);

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'fecha': fecha,
        'lesion': lesion ? 1 : 0,
        'circunstancia': circunstancia,
        'nota': nota,
      };

  factory Caida.fromMap(Map<String, Object?> m) => Caida(
        id: m['id'] as int?,
        fecha: m['fecha'] as String,
        lesion: (m['lesion'] as int? ?? 0) == 1,
        circunstancia: m['circunstancia'] as String?,
        nota: m['nota'] as String?,
      );
}
