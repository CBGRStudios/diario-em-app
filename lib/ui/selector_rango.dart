import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';

/// Rangos de fecha que comparten el Historial y el Informe.
/// `dias == null` significa «Todo» (desde el primer registro).
class RangoDias {
  final int? dias;
  final String etiqueta;
  const RangoDias(this.dias, this.etiqueta);
}

const List<RangoDias> rangosDisponibles = [
  RangoDias(30, '30 días'),
  RangoDias(90, '90 días'),
  RangoDias(180, '6 meses'),
  RangoDias(365, '1 año'),
  RangoDias(null, 'Todo'),
];

/// Fila de chips para elegir el rango. Se envuelve a varias líneas en pantallas
/// estrechas, en vez de apretujar cinco opciones en un botón segmentado.
class SelectorRango extends StatelessWidget {
  const SelectorRango({super.key, required this.dias, required this.onChanged});

  /// Días seleccionados; `null` = «Todo».
  final int? dias;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final r in rangosDisponibles)
          ChoiceChip(
            label: Text(rangoL10n(l, r.dias)),
            selected: dias == r.dias,
            onSelected: (_) {
              if (dias != r.dias) onChanged(r.dias);
            },
          ),
      ],
    );
  }
}
