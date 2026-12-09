/// Mapa corporal del dolor y los síntomas sensitivos (hormigueo,
/// entumecimiento, dolor) por zona del cuerpo. Cada día se marca en qué zonas
/// hay molestia y con qué intensidad (0..3). Se guarda una fila por (fecha,
/// zona); todo en el dispositivo. Orientativo para la consulta, no diagnóstico.
library;

/// Cara del cuerpo en la que está la zona.
enum VistaCuerpo { frente, espalda }

/// Escala de intensidad (índice 0..3).
const List<String> escalaDolor = ['Sin dolor', 'Leve', 'Moderado', 'Intenso'];

/// Intensidad máxima.
const int maxDolor = 3;

/// Una zona del cuerpo, con su posición relativa (0..1) sobre la silueta para
/// dibujar el punto tocable. [x] 0 = izquierda de la imagen, 1 = derecha;
/// [y] 0 = arriba, 1 = abajo. Las etiquetas «izquierdo/derecho» son las del
/// cuerpo de la persona, situadas como si se mirara de frente (o de espaldas).
class ZonaCuerpo {
  final String clave;
  final String etiqueta;
  final VistaCuerpo vista;
  final double x;
  final double y;

  const ZonaCuerpo(this.clave, this.etiqueta, this.vista, this.x, this.y);
}

/// Todas las zonas del mapa, en las dos vistas.
const List<ZonaCuerpo> zonasCuerpo = [
  // --- Frente ---
  ZonaCuerpo('cabeza', 'Cabeza', VistaCuerpo.frente, 0.50, 0.06),
  ZonaCuerpo('cuello', 'Cuello', VistaCuerpo.frente, 0.50, 0.15),
  ZonaCuerpo('hombro_izq', 'Hombro izquierdo', VistaCuerpo.frente, 0.31, 0.21),
  ZonaCuerpo('hombro_der', 'Hombro derecho', VistaCuerpo.frente, 0.69, 0.21),
  ZonaCuerpo('pecho', 'Pecho', VistaCuerpo.frente, 0.50, 0.28),
  ZonaCuerpo('brazo_izq', 'Brazo izquierdo', VistaCuerpo.frente, 0.22, 0.34),
  ZonaCuerpo('brazo_der', 'Brazo derecho', VistaCuerpo.frente, 0.78, 0.34),
  ZonaCuerpo('abdomen', 'Abdomen', VistaCuerpo.frente, 0.50, 0.40),
  ZonaCuerpo('mano_izq', 'Mano izquierda', VistaCuerpo.frente, 0.17, 0.48),
  ZonaCuerpo('mano_der', 'Mano derecha', VistaCuerpo.frente, 0.83, 0.48),
  ZonaCuerpo('muslo_izq', 'Muslo izquierdo', VistaCuerpo.frente, 0.42, 0.60),
  ZonaCuerpo('muslo_der', 'Muslo derecho', VistaCuerpo.frente, 0.58, 0.60),
  ZonaCuerpo('rodilla_izq', 'Rodilla izquierda', VistaCuerpo.frente, 0.42, 0.72),
  ZonaCuerpo('rodilla_der', 'Rodilla derecha', VistaCuerpo.frente, 0.58, 0.72),
  ZonaCuerpo('pierna_izq', 'Pierna izquierda', VistaCuerpo.frente, 0.42, 0.84),
  ZonaCuerpo('pierna_der', 'Pierna derecha', VistaCuerpo.frente, 0.58, 0.84),
  ZonaCuerpo('pie_izq', 'Pie izquierdo', VistaCuerpo.frente, 0.42, 0.95),
  ZonaCuerpo('pie_der', 'Pie derecho', VistaCuerpo.frente, 0.58, 0.95),
  // --- Espalda ---
  ZonaCuerpo('nuca', 'Nuca', VistaCuerpo.espalda, 0.50, 0.08),
  ZonaCuerpo('espalda_alta', 'Espalda alta', VistaCuerpo.espalda, 0.50, 0.26),
  ZonaCuerpo('espalda_media', 'Espalda media', VistaCuerpo.espalda, 0.50, 0.36),
  ZonaCuerpo('lumbar', 'Zona lumbar', VistaCuerpo.espalda, 0.50, 0.45),
  ZonaCuerpo('gluteo_izq', 'Glúteo izquierdo', VistaCuerpo.espalda, 0.42, 0.52),
  ZonaCuerpo('gluteo_der', 'Glúteo derecho', VistaCuerpo.espalda, 0.58, 0.52),
  ZonaCuerpo('gemelo_izq', 'Gemelo izquierdo', VistaCuerpo.espalda, 0.42, 0.84),
  ZonaCuerpo('gemelo_der', 'Gemelo derecho', VistaCuerpo.espalda, 0.58, 0.84),
];

/// Mapa clave → etiqueta, para resolver nombres (p. ej. en el informe).
final Map<String, String> _etiquetaPorClave = {
  for (final z in zonasCuerpo) z.clave: z.etiqueta,
};

/// Etiqueta legible de una zona por su clave (o la propia clave si no está).
String etiquetaZona(String clave) => _etiquetaPorClave[clave] ?? clave;

/// Zonas de una vista concreta.
List<ZonaCuerpo> zonasDe(VistaCuerpo vista) =>
    zonasCuerpo.where((z) => z.vista == vista).toList();

/// Una fila cruda del mapa: una zona con molestia en una fecha, y su
/// intensidad (1..3). Se usa para armar el resumen del informe.
class RegistroDolor {
  final String fecha;
  final String zona;
  final int intensidad;

  const RegistroDolor({
    required this.fecha,
    required this.zona,
    required this.intensidad,
  });

  factory RegistroDolor.fromMap(Map<String, Object?> m) => RegistroDolor(
        fecha: m['fecha'] as String,
        zona: m['zona'] as String,
        intensidad: m['intensidad'] as int,
      );
}
