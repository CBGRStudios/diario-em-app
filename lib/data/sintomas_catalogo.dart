/// Catálogo de síntomas que se registran a diario, agrupados por categoría
/// (ver SPEC §5, pantalla de registro detallado). Las claves son estables: se
/// guardan en la base y no deben cambiar aunque cambie la etiqueta visible.
library;

/// Un síntoma concreto: [clave] estable en la base, [etiqueta] visible.
class SintomaDef {
  final String clave;
  final String etiqueta;
  const SintomaDef(this.clave, this.etiqueta);
}

/// Una categoría plegable con sus síntomas.
class CategoriaSintomas {
  final String titulo;
  final List<SintomaDef> sintomas;
  const CategoriaSintomas(this.titulo, this.sintomas);
}

/// Intensidad 0..3. El 0 es «ausente» y no se guarda.
const List<String> intensidadLabels = ['No', 'Leve', 'Mod.', 'Int.'];

/// Etiqueta visible de una clave de síntoma; si no está en el catálogo
/// (p. ej. una clave antigua ya retirada), devuelve la propia clave.
String etiquetaSintoma(String clave) {
  for (final categoria in catalogoSintomas) {
    for (final s in categoria.sintomas) {
      if (s.clave == clave) return s.etiqueta;
    }
  }
  return clave;
}

// Catálogo basado en los síntomas frecuentes de la EM que recoge Esclerosis
// Múltiple España (esclerosismultiple.com). Las claves nuevas son aditivas: no
// cambian las antiguas ni tocan los datos ya guardados.
const List<CategoriaSintomas> catalogoSintomas = [
  CategoriaSintomas('Neurológico y motor', [
    SintomaDef('hormigueo', 'Hormigueo o entumecimiento'),
    SintomaDef('espasticidad', 'Espasticidad o rigidez'),
    SintomaDef('debilidad', 'Debilidad muscular'),
    SintomaDef('temblor', 'Temblor'),
    SintomaDef('coordinacion', 'Falta de coordinación (ataxia)'),
    SintomaDef('equilibrio', 'Problemas de equilibrio'),
    SintomaDef('vertigo', 'Vértigo o mareo'),
    SintomaDef('dolor', 'Dolor neuropático'),
    SintomaDef('abrazo', 'Abrazo de la EM (opresión en el tronco)'),
  ]),
  CategoriaSintomas('Visión', [
    SintomaDef('vision_borrosa', 'Visión borrosa'),
    SintomaDef('vision_doble', 'Visión doble'),
    SintomaDef('neuritis', 'Dolor o pérdida de visión en un ojo'),
  ]),
  CategoriaSintomas('Cognición', [
    SintomaDef('niebla', 'Niebla mental (concentración o memoria)'),
  ]),
  CategoriaSintomas('Habla y deglución', [
    SintomaDef('habla', 'Dificultad al hablar'),
    SintomaDef('tragar', 'Dificultad al tragar'),
  ]),
  CategoriaSintomas('Vejiga, intestino e intimidad', [
    SintomaDef('vejiga', 'Problemas de vejiga (urgencia o frecuencia)'),
    SintomaDef('intestino', 'Estreñimiento o problemas intestinales'),
    SintomaDef('sexual', 'Problemas de intimidad o sexuales'),
  ]),
  CategoriaSintomas('Energía y calor', [
    SintomaDef('sueno', 'Mala calidad del sueño'),
    SintomaDef('calor', 'Sensibilidad al calor'),
  ]),
];
