/// Un medicamento del esquema del usuario (SPEC §5, pantalla 4). Puede ser una
/// Terapia Modificadora de la Enfermedad (TME), un esteroide o un sintomático.
/// [activo] permite ocultarlo sin borrar su historial de adherencia.
library;

class Medicamento {
  final int? id;
  final String nombre;
  final String tipo;
  final String? dosis;
  final String? pauta;
  final bool activo;

  const Medicamento({
    this.id,
    required this.nombre,
    required this.tipo,
    this.dosis,
    this.pauta,
    this.activo = true,
  });

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'nombre': nombre,
        'tipo': tipo,
        'dosis': dosis,
        'pauta': pauta,
        'activo': activo ? 1 : 0,
      };

  factory Medicamento.fromMap(Map<String, Object?> m) => Medicamento(
        id: m['id'] as int?,
        nombre: m['nombre'] as String,
        tipo: m['tipo'] as String,
        dosis: m['dosis'] as String?,
        pauta: m['pauta'] as String?,
        activo: (m['activo'] as int) == 1,
      );
}

/// Tipos de medicamento y sus etiquetas.
class TipoMedicamento {
  static const String tme = 'tme';
  static const String esteroide = 'esteroide';
  static const String sintomatico = 'sintomatico';

  static const List<String> orden = [tme, esteroide, sintomatico];

  static const Map<String, String> etiquetas = {
    tme: 'TME',
    esteroide: 'Esteroide',
    sintomatico: 'Sintomático',
  };

  static String etiqueta(String t) => etiquetas[t] ?? t;
}
