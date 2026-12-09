/// Registro de inyecciones de tratamiento modificador (TME inyectable) y
/// rotación del sitio de pinchazo, para no repetir zona (evita lipoatrofia y
/// molestias). Todo se guarda en el dispositivo.
library;

/// Zonas de inyección en un orden de rotación razonable (alternando lados).
const List<String> sitiosInyeccion = [
  'Muslo izquierdo',
  'Muslo derecho',
  'Abdomen izquierdo',
  'Abdomen derecho',
  'Brazo izquierdo',
  'Brazo derecho',
  'Glúteo izquierdo',
  'Glúteo derecho',
];

class Inyeccion {
  final int? id;

  /// Fecha de la inyección (ISO `YYYY-MM-DD`).
  final String fecha;

  /// Zona del pinchazo (una de [sitiosInyeccion], aunque se admite texto libre
  /// por si en el futuro se añaden zonas).
  final String sitio;
  final String? nota;

  const Inyeccion({
    this.id,
    required this.fecha,
    required this.sitio,
    this.nota,
  });

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'fecha': fecha,
        'sitio': sitio,
        'nota': nota,
      };

  factory Inyeccion.fromMap(Map<String, Object?> m) => Inyeccion(
        id: m['id'] as int?,
        fecha: m['fecha'] as String,
        sitio: m['sitio'] as String,
        nota: m['nota'] as String?,
      );
}

/// Siguiente zona sugerida: la que lleva más tiempo sin usarse (o que no se ha
/// usado nunca), y a igualdad, la primera en el orden de [sitios]. Pura y
/// determinista. [historial] puede venir en cualquier orden.
String siguienteSitio(
  List<Inyeccion> historial, [
  List<String> sitios = sitiosInyeccion,
]) {
  if (sitios.isEmpty) return '';
  // Clave de prioridad por zona: su uso más reciente, o '' si nunca se usó
  // (cadena vacía ordena antes que cualquier fecha ISO → máxima prioridad).
  String ultimoUso(String s) {
    var max = '';
    for (final i in historial) {
      if (i.sitio == s && i.fecha.compareTo(max) > 0) max = i.fecha;
    }
    return max;
  }

  var mejor = sitios.first;
  var mejorClave = ultimoUso(mejor);
  for (final s in sitios.skip(1)) {
    final c = ultimoUso(s);
    if (c.compareTo(mejorClave) < 0) {
      mejor = s;
      mejorClave = c;
    }
  }
  return mejor;
}
