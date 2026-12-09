import 'package:material_ui/material_ui.dart';

import '../data/checkin.dart';

/// Etiquetas del calor del día (índice 0..3). El calor (fenómeno de Uhthoff)
/// es clave en EM; se guarda como el síntoma `calor` para que el motor de
/// correlación lo cruce con el ánimo y la fatiga.
const List<String> calorLabels = ['Nada', 'Algo', 'Bastante', 'Mucho'];

/// Abre la hoja de check-in de hoy. Devuelve `(checkin, calor)` a guardar —el
/// calor es la intensidad 0..3 del síntoma `calor`— o null si se cierra sin
/// guardar. Si [inicial]/[calorInicial] vienen, precarga sus valores (editar
/// el check-in de hoy).
Future<(Checkin, int)?> mostrarHojaCheckin(
  BuildContext context, {
  Checkin? inicial,
  int calorInicial = 0,
}) {
  return showModalBottomSheet<(Checkin, int)>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _HojaCheckin(inicial: inicial, calorInicial: calorInicial),
  );
}

class _HojaCheckin extends StatefulWidget {
  const _HojaCheckin({this.inicial, this.calorInicial = 0});

  final Checkin? inicial;
  final int calorInicial;

  @override
  State<_HojaCheckin> createState() => _HojaCheckinState();
}

class _HojaCheckinState extends State<_HojaCheckin> {
  late int _animo;
  late int _fatiga;
  late int _calor;
  late final TextEditingController _nota;

  @override
  void initState() {
    super.initState();
    _animo = widget.inicial?.animo ?? 1;
    _fatiga = widget.inicial?.fatiga ?? 0;
    _calor = widget.calorInicial.clamp(0, calorLabels.length - 1);
    _nota = TextEditingController(text: widget.inicial?.nota ?? '');
  }

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  void _guardar() {
    final texto = _nota.text.trim();
    Navigator.pop(
      context,
      (
        Checkin(
          fecha: Checkin.hoyIso(),
          animo: _animo,
          fatiga: _fatiga,
          nota: texto.isEmpty ? null : texto,
        ),
        _calor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Deja sitio al teclado cuando se escribe la nota.
    final insets = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + insets),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('¿Cómo estás hoy?', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 20),

            Text('Ánimo', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Row(
              children: [
                for (var i = 0; i < Checkin.animoLabels.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _OpcionAnimo(
                      emoji: Checkin.animoEmoji[i],
                      etiqueta: Checkin.animoLabels[i],
                      seleccionado: _animo == i,
                      onTap: () => setState(() => _animo = i),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 20),

            Text('Fatiga', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: [
                for (var i = 0; i < Checkin.fatigaLabels.length; i++)
                  ButtonSegment<int>(value: i, label: Text(Checkin.fatigaLabels[i])),
              ],
              selected: {_fatiga},
              onSelectionChanged: (s) => setState(() => _fatiga = s.first),
            ),
            const SizedBox(height: 20),

            Text('¿Te ha afectado el calor?',
                style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              showSelectedIcon: false,
              segments: [
                for (var i = 0; i < calorLabels.length; i++)
                  ButtonSegment<int>(value: i, label: Text(calorLabels[i])),
              ],
              selected: {_calor},
              onSelectionChanged: (s) => setState(() => _calor = s.first),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: _nota,
              minLines: 1,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: 'Nota (opcional)',
                hintText: '¿Algo de hoy que quieras recordar?',
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 24),

            FilledButton(
              onPressed: _guardar,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tarjeta de opción de ánimo: emoji grande y etiqueta, resaltada al elegirla.
/// Objetivo táctil amplio, pensado para fatiga o temblor.
class _OpcionAnimo extends StatelessWidget {
  const _OpcionAnimo({
    required this.emoji,
    required this.etiqueta,
    required this.seleccionado,
    required this.onTap,
  });

  final String emoji;
  final String etiqueta;
  final bool seleccionado;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: seleccionado ? cs.primaryContainer : cs.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 88,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: seleccionado ? cs.primary : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 30)),
              const SizedBox(height: 4),
              Text(
                etiqueta,
                style: TextStyle(
                  color: seleccionado
                      ? cs.onPrimaryContainer
                      : cs.onSurfaceVariant,
                  fontWeight:
                      seleccionado ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
