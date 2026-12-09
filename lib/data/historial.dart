/// Transformaciones puras para el Historial (SPEC §5, pantalla 6). Separadas
/// de la UI y de la base para poder probarlas sin pintar ni abrir SQLite.
library;

import 'sintomas_catalogo.dart';

/// La serie de intensidades de un síntoma a lo largo de unos días.
class SerieSintoma {
  final String clave;
  final String etiqueta;
  final List<int> intensidades; // alineada a las fechas; 0 el día sin registro

  const SerieSintoma({
    required this.clave,
    required this.etiqueta,
    required this.intensidades,
  });
}

/// Para cada síntoma del catálogo con al menos un registro (> 0) en los días
/// del eje [fechas], su serie de intensidades alineada a esas fechas (0 el día
/// que no se registró), en el orden del catálogo. Los síntomas que nunca
/// aparecen no salen, para no llenar la pantalla de líneas planas.
List<SerieSintoma> seriesSintomas(
  List<String> fechas,
  Map<String, Map<String, int>> sintomasPorDia,
) {
  final presentes = <String>{};
  for (final f in fechas) {
    final delDia = sintomasPorDia[f];
    if (delDia == null) continue;
    for (final e in delDia.entries) {
      if (e.value > 0) presentes.add(e.key);
    }
  }
  final series = <SerieSintoma>[];
  for (final categoria in catalogoSintomas) {
    for (final s in categoria.sintomas) {
      if (!presentes.contains(s.clave)) continue;
      series.add(SerieSintoma(
        clave: s.clave,
        etiqueta: s.etiqueta,
        intensidades: [
          for (final f in fechas) sintomasPorDia[f]?[s.clave] ?? 0,
        ],
      ));
    }
  }
  return series;
}
