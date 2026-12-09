import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/brote.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/historial.dart';
import 'mini_grafica.dart';
import 'selector_rango.dart';

/// Historial y gráficas (SPEC §5, pantalla 6). Tendencias de fatiga, ánimo y
/// de cada síntoma registrado en el rango elegido (30 días … 1 año, o todo),
/// la lista de días con su nº de síntomas y los brotes del periodo.
class PantallaHistorial extends StatefulWidget {
  const PantallaHistorial({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaHistorial> createState() => _PantallaHistorialState();
}

class _PantallaHistorialState extends State<PantallaHistorial> {
  int? _dias = 30; // null = Todo

  List<Checkin> _asc = []; // del más antiguo al más reciente (para la gráfica)
  List<SerieSintoma> _sintomas = [];
  Map<String, int> _conteo = {};
  List<Brote> _brotes = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final hasta = DateTime.now();
    final hi = Checkin.hoyIso(hasta);
    final di = _dias == null
        ? (await widget.db.primeraFechaCheckin() ?? hi)
        : Checkin.hoyIso(hasta.subtract(Duration(days: _dias! - 1)));
    final checkins = await widget.db.checkinsEntre(di, hi); // asc
    final sintomasPorDia = await widget.db.sintomasPorDiaEntre(di, hi);
    final brotes = await widget.db.brotesEntre(di, hi);
    if (!mounted) return;
    final fechas = [for (final c in checkins) c.fecha];
    setState(() {
      _asc = checkins;
      _sintomas = seriesSintomas(fechas, sintomasPorDia);
      _conteo = {
        for (final e in sintomasPorDia.entries) e.key: e.value.length,
      };
      _brotes = brotes;
      _cargando = false;
    });
  }

  void _cambiarRango(int? dias) {
    setState(() => _dias = dias);
    _cargar();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final vacio = _asc.isEmpty && _sintomas.isEmpty && _brotes.isEmpty;
    return Scaffold(
      appBar: AppBar(title: Text(l.navHistorial)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: SelectorRango(dias: _dias, onChanged: _cambiarRango),
                ),
                Expanded(
                  child: vacio
                      ? const _Vacio()
                      : _Contenido(
                          asc: _asc,
                          sintomas: _sintomas,
                          conteo: _conteo,
                          brotes: _brotes,
                        ),
                ),
              ],
            ),
    );
  }
}

class _Vacio extends StatelessWidget {
  const _Vacio();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.insights_outlined,
              size: 64, color: theme.colorScheme.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 16),
          Text(
            l.histVacioTitulo,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            l.histVacioCuerpo,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _Contenido extends StatelessWidget {
  const _Contenido({
    required this.asc,
    required this.sintomas,
    required this.conteo,
    required this.brotes,
  });

  final List<Checkin> asc;
  final List<SerieSintoma> sintomas;
  final Map<String, int> conteo;
  final List<Brote> brotes;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final rango = asc.isEmpty
        ? ''
        : asc.length == 1
            ? _fechaCorta(asc.first.fecha)
            : '${_fechaCorta(asc.first.fecha)} – ${_fechaCorta(asc.last.fecha)}';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (asc.isNotEmpty) ...[
          _TituloSeccion(icono: Icons.show_chart, texto: l.histTendencias),
          const SizedBox(height: 8),
          _TarjetaGrafica(
            titulo: l.histFatigaTitulo,
            subtitulo: rango,
            valores: [for (final c in asc) c.fatiga],
            maximo: 3,
            color: theme.colorScheme.error,
          ),
          const SizedBox(height: 12),
          _TarjetaGrafica(
            titulo: l.histAnimoTitulo,
            subtitulo: rango,
            valores: [for (final c in asc) c.animo],
            maximo: 2,
            color: theme.colorScheme.primary,
          ),
        ],
        if (sintomas.isNotEmpty) ...[
          const SizedBox(height: 20),
          _TituloSeccion(
              icono: Icons.healing_outlined, texto: l.histSintomasTitulo),
          const SizedBox(height: 8),
          for (final s in sintomas) ...[
            _TarjetaGrafica(
              titulo: sintomaL10n(l, s.clave),
              subtitulo: rango,
              valores: s.intensidades,
              maximo: 3,
              color: theme.colorScheme.tertiary,
            ),
            const SizedBox(height: 12),
          ],
        ],
        if (asc.isNotEmpty) ...[
          const SizedBox(height: 8),
          _TituloSeccion(
              icono: Icons.event_note_outlined, texto: l.histDiasRegistrados),
          const SizedBox(height: 8),
          Card(
            child: Column(
              // De más reciente a más antiguo.
              children: [
                for (final c in asc.reversed)
                  ListTile(
                    title: Text(_fechaCorta(c.fecha)),
                    subtitle: Text(_resumen(c, l)),
                  ),
              ],
            ),
          ),
        ],
        if (brotes.isNotEmpty) ...[
          const SizedBox(height: 20),
          _TituloSeccion(
              icono: Icons.warning_amber_outlined, texto: l.histBrotes),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                for (final b in brotes)
                  ListTile(
                    leading: Icon(Icons.flag_outlined,
                        color: theme.colorScheme.primary),
                    title: Text(categoriaBroteL10n(l, b.categoria)),
                    subtitle: Text(_fechaCorta(b.fecha)),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  String _resumen(Checkin c, AppLocalizations l) {
    final animo = '${Checkin.animoEmoji[c.animo]} ${animoL10n(l, c.animo)}';
    final fatiga = '${l.etqFatiga}: ${fatigaL10n(l, c.fatiga)}';
    final n = conteo[c.fecha] ?? 0;
    final sintomas = n > 0 ? ' · ${l.histNSintomas(n)}' : '';
    return '$animo · $fatiga$sintomas';
  }
}

class _TarjetaGrafica extends StatelessWidget {
  const _TarjetaGrafica({
    required this.titulo,
    required this.subtitulo,
    required this.valores,
    required this.maximo,
    required this.color,
  });

  final String titulo;
  final String subtitulo;
  final List<int> valores;
  final int maximo;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo, style: theme.textTheme.titleMedium),
            Text(subtitulo, style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            MiniGrafica(valores: valores, maximo: maximo, color: color),
          ],
        ),
      ),
    );
  }
}

/// Cabecera de sección con icono, para separar bloques del historial.
class _TituloSeccion extends StatelessWidget {
  const _TituloSeccion({required this.icono, required this.texto});

  final IconData icono;
  final String texto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icono, size: 20, color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Text(texto, style: theme.textTheme.titleMedium),
      ],
    );
  }
}

/// `YYYY-MM-DD` → `DD/MM`.
String _fechaCorta(String iso) {
  final p = iso.split('-');
  return p.length == 3 ? '${p[2]}/${p[1]}' : iso;
}
