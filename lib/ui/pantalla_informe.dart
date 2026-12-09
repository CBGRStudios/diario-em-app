import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../l10n/app_localizations.dart';
import '../data/db.dart';
import '../data/informe.dart';
import '../pdf/fuentes_pdf.dart';
import '../pdf/informe_pdf.dart';
import 'selector_rango.dart';

/// Informe para el neurólogo (SPEC §5/§8). La persona elige un periodo, ve un
/// resumen y genera un PDF para compartir en consulta. Es gratis, como toda
/// la app.
class PantallaInforme extends StatefulWidget {
  const PantallaInforme({
    super.key,
    required this.db,
  });

  final AppDb db;

  @override
  State<PantallaInforme> createState() => _PantallaInformeState();
}

class _PantallaInformeState extends State<PantallaInforme> {
  int? _dias = 90; // null = Todo
  DatosInforme? _datos;
  bool _cargando = true;
  bool _generando = false;
  int _preguntasPendientes = 0;

  // Qué apartados incluir (la persona lo elige antes de generar).
  bool _incResumen = true;
  bool _incSintomas = true;
  bool _incDolor = true;
  bool _incBrotes = true;
  bool _incCaidas = true;
  bool _incMedicacion = true;
  bool _incSueno = true;
  bool _incFatiga = true;
  bool _incPdds = true;
  bool _incVb = true;
  bool _incluirPreguntas = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    setState(() => _cargando = true);
    final hasta = DateTime.now();
    final DateTime desde;
    if (_dias == null) {
      final primera = await widget.db.primeraFechaCheckin();
      desde = primera != null ? DateTime.parse(primera) : hasta;
    } else {
      desde = hasta.subtract(Duration(days: _dias! - 1));
    }
    final datos = await widget.db.datosInforme(desde, hasta);
    final pendientes = await widget.db.preguntasPendientes();
    if (!mounted) return;
    setState(() {
      _datos = datos;
      _preguntasPendientes = pendientes.length;
      _cargando = false;
    });
  }

  Future<void> _generar() async {
    final datos = _datos;
    if (datos == null || _generando) return;
    final l = AppLocalizations.of(context)!;
    setState(() => _generando = true);
    try {
      final tema = await temaInforme();
      final preguntas = (_incluirPreguntas && _preguntasPendientes > 0)
          ? (await widget.db.preguntasPendientes())
              .map((p) => p.texto)
              .toList()
          : const <String>[];
      final secciones = SeccionesInforme(
        resumen: _incResumen,
        sintomas: _incSintomas,
        dolor: _incDolor,
        brotes: _incBrotes,
        caidas: _incCaidas,
        medicacion: _incMedicacion,
        sueno: _incSueno,
        fatiga: _incFatiga,
        pdds: _incPdds,
        vb: _incVb,
        preguntas: _incluirPreguntas,
      );
      final bytes = await construirInformePdf(
        datos,
        tema: tema,
        preguntas: preguntas,
        secciones: secciones,
        l: l,
      );
      await Printing.sharePdf(bytes: bytes, filename: nombreArchivoInforme(datos));
    } catch (e) {
      if (mounted) _avisar(l.informeErrorPdf);
    } finally {
      if (mounted) setState(() => _generando = false);
    }
  }

  void _avisar(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    final datos = _datos;
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.informeTitulo)),
      body: _cargando || datos == null
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    l.informeEligePeriodo,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  SelectorRango(
                    dias: _dias,
                    onChanged: (d) {
                      setState(() => _dias = d);
                      _cargar();
                    },
                  ),
                  const SizedBox(height: 16),
                  _Previo(datos: datos),
                  const SizedBox(height: 16),
                  Text(
                    l.informeQueIncluir,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Card(
                    child: Column(
                      children: [
                        _ConmutadorSeccion(
                          titulo: l.informeResumenPeriodo,
                          valor: _incResumen,
                          onChanged: (v) => setState(() => _incResumen = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.tituloSintomas,
                          valor: _incSintomas,
                          onChanged: (v) => setState(() => _incSintomas = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.mapaDolor,
                          valor: _incDolor,
                          onChanged: (v) => setState(() => _incDolor = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.posiblesBrotes,
                          valor: _incBrotes,
                          onChanged: (v) => setState(() => _incBrotes = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.caidas,
                          valor: _incCaidas,
                          onChanged: (v) => setState(() => _incCaidas = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.medicacionAdherencia,
                          valor: _incMedicacion,
                          onChanged: (v) => setState(() => _incMedicacion = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.sueno,
                          valor: _incSueno,
                          onChanged: (v) => setState(() => _incSueno = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.fatigaMfis5,
                          valor: _incFatiga,
                          onChanged: (v) => setState(() => _incFatiga = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.discapacidadPdds,
                          valor: _incPdds,
                          onChanged: (v) => setState(() => _incPdds = v),
                        ),
                        _ConmutadorSeccion(
                          titulo: l.vejigaIntestino,
                          valor: _incVb,
                          onChanged: (v) => setState(() => _incVb = v),
                        ),
                        if (_preguntasPendientes > 0)
                          _ConmutadorSeccion(
                            titulo: l.misPreguntas,
                            subtitulo: l.informePreguntasPendientes(
                                _preguntasPendientes),
                            valor: _incluirPreguntas,
                            onChanged: (v) =>
                                setState(() => _incluirPreguntas = v),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: (_generando || datos.vacio) ? null : _generar,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                    icon: _generando
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.picture_as_pdf),
                    label:
                        Text(_generando ? l.informeGenerando : l.informeGenerar),
                  ),
                  if (datos.vacio) ...[
                    const SizedBox(height: 8),
                    Text(
                      l.informeVacioPeriodo,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}

/// Vista previa de lo que llevará el informe, para no generar a ciegas.
class _Previo extends StatelessWidget {
  const _Previo({required this.datos});

  final DatosInforme datos;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final medsConToma = datos.adherencia.where((a) => a.diasTomado > 0).length;
    final filas = <(IconData, String, String)>[
      (Icons.event_available_outlined, l.previoDiasCheckin,
          l.previoDeN('${datos.diasConCheckin}', '${datos.diasPeriodo}')),
      (Icons.sentiment_satisfied_outlined, l.previoAnimoMedio,
          _media(l, datos.mediaAnimo, 2)),
      (Icons.battery_2_bar_outlined, l.previoFatigaMedia,
          _media(l, datos.mediaFatiga, 3)),
      (Icons.healing_outlined, l.previoSintomasDistintos,
          '${datos.sintomas.length}'),
      (Icons.accessibility_new, l.previoDiasDolor, '${datos.dolor.dias}'),
      (Icons.warning_amber_outlined, l.posiblesBrotes,
          '${datos.brotes.length}'),
      (Icons.personal_injury_outlined, l.caidas, '${datos.caidas.total}'),
      (Icons.medication_outlined, l.previoMedsConToma, '$medsConToma'),
      (Icons.bedtime_outlined, l.previoNochesSueno, '${datos.sueno.noches}'),
      (
        Icons.battery_charging_full_outlined,
        l.fatigaMfis5,
        datos.fatiga.ultimoTotal != null
            ? '${datos.fatiga.ultimoTotal}/20'
            : '—'
      ),
      (
        Icons.accessible_outlined,
        l.discapacidadPdds,
        datos.pdds.ultimoNivel != null ? '${datos.pdds.ultimoNivel}/8' : '—'
      ),
      (Icons.healing_outlined, l.previoDiasVb, '${datos.vb.dias}'),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.informeIncluira, style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            for (var i = 0; i < filas.length; i++) ...[
              if (i > 0) Divider(height: 1, color: theme.colorScheme.outlineVariant),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    Icon(filas[i].$1,
                        size: 20, color: theme.colorScheme.primary),
                    const SizedBox(width: 12),
                    Expanded(child: Text(filas[i].$2)),
                    Text(
                      filas[i].$3,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _media(AppLocalizations l, double? valor, int maximo) =>
      valor == null ? '—' : l.previoDeN(valor.toStringAsFixed(1), '$maximo');
}

/// Un interruptor de apartado en la tarjeta «Qué incluir».
class _ConmutadorSeccion extends StatelessWidget {
  const _ConmutadorSeccion({
    required this.titulo,
    this.subtitulo,
    required this.valor,
    required this.onChanged,
  });

  final String titulo;
  final String? subtitulo;
  final bool valor;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      dense: true,
      title: Text(titulo),
      subtitle: subtitulo != null ? Text(subtitulo!) : null,
      value: valor,
      onChanged: onChanged,
    );
  }
}
