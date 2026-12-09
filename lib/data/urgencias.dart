/// Datos para una tarjeta de urgencias: lo imprescindible que enseñar al
/// personal sanitario en una urgencia (diagnóstico/tipo de EM, alergias, grupo
/// sanguíneo, avisos importantes y un contacto). Es un único registro editable;
/// el tratamiento (TME y demás) se toma en vivo de la medicación activa, para
/// no duplicar dato. Todo se guarda en el dispositivo.
library;

/// Grupos sanguíneos para el desplegable (cadena vacía = sin especificar).
const List<String> gruposSanguineos = [
  '',
  '0−',
  '0+',
  'A−',
  'A+',
  'B−',
  'B+',
  'AB−',
  'AB+',
];

class DatosUrgencias {
  /// Diagnóstico / tipo de EM (p. ej. «EM remitente-recurrente»).
  final String? tipoEm;
  final String? alergias;
  final String? grupoSanguineo;

  /// Avisos importantes (p. ej. «en tratamiento inmunosupresor: riesgo de
  /// infección»).
  final String? avisos;
  final String? contactoNombre;
  final String? contactoTelefono;

  const DatosUrgencias({
    this.tipoEm,
    this.alergias,
    this.grupoSanguineo,
    this.avisos,
    this.contactoNombre,
    this.contactoTelefono,
  });

  /// No hay ningún dato propio relleno.
  bool get vacio =>
      _vacioStr(tipoEm) &&
      _vacioStr(alergias) &&
      _vacioStr(grupoSanguineo) &&
      _vacioStr(avisos) &&
      _vacioStr(contactoNombre) &&
      _vacioStr(contactoTelefono);

  bool get tieneContacto =>
      !_vacioStr(contactoNombre) || !_vacioStr(contactoTelefono);

  static bool _vacioStr(String? s) => s == null || s.trim().isEmpty;

  /// Limpia espacios y convierte vacíos en null, para no guardar ruido.
  DatosUrgencias normalizado() {
    String? limpio(String? s) {
      final t = s?.trim();
      return (t == null || t.isEmpty) ? null : t;
    }

    return DatosUrgencias(
      tipoEm: limpio(tipoEm),
      alergias: limpio(alergias),
      grupoSanguineo: limpio(grupoSanguineo),
      avisos: limpio(avisos),
      contactoNombre: limpio(contactoNombre),
      contactoTelefono: limpio(contactoTelefono),
    );
  }

  /// Fila de la base. Siempre el mismo id: es un único registro.
  Map<String, Object?> toMap() => {
        'id': 1,
        'tipo_em': tipoEm,
        'alergias': alergias,
        'grupo_sanguineo': grupoSanguineo,
        'avisos': avisos,
        'contacto_nombre': contactoNombre,
        'contacto_telefono': contactoTelefono,
      };

  factory DatosUrgencias.fromMap(Map<String, Object?> m) => DatosUrgencias(
        tipoEm: m['tipo_em'] as String?,
        alergias: m['alergias'] as String?,
        grupoSanguineo: m['grupo_sanguineo'] as String?,
        avisos: m['avisos'] as String?,
        contactoNombre: m['contacto_nombre'] as String?,
        contactoTelefono: m['contacto_telefono'] as String?,
      );
}
