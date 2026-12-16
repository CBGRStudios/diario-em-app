import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../data/backup.dart';
import '../data/db.dart';
import '../notificaciones/recordatorios.dart';
import 'apariencia.dart';

/// URL de Ko-fi para donaciones («Apoya el desarrollo»). Vacía = no se muestra
/// el botón. Rellénala con tu página, p. ej. 'https://ko-fi.com/tuusuario'.
/// Donar no desbloquea nada: por eso se puede enlazar fuera de Play Billing.
const String kKofiUrl = 'https://ko-fi.com/cbgrstudios';

/// URL pública de la política de privacidad (Play la exige y debe enlazarse
/// desde la app). Hospedada en GitHub Pages con dominio propio.
const String kPrivacidadUrl =
    'https://legal.cbgrstudios.com/diario-em/privacidad.html';

/// Ajustes (SPEC §5/§6): recordatorio diario de medicación, borrar todos los
/// datos (son tuyos) y una ficha honesta de qué es la app y dónde viven los
/// datos.
class PantallaAjustes extends StatefulWidget {
  const PantallaAjustes({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaAjustes> createState() => _PantallaAjustesState();
}

class _PantallaAjustesState extends State<PantallaAjustes> {
  static const String _version = '1.0.1';

  bool _activo = false;
  TimeOfDay _hora = const TimeOfDay(hour: 9, minute: 0);
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final activo = await widget.db.leerAjuste(ajusteRecordatorioActivo);
    final hora = parseHora(await widget.db.leerAjuste(ajusteRecordatorioHora));
    if (!mounted) return;
    setState(() {
      _activo = activo == '1';
      if (hora != null) _hora = TimeOfDay(hour: hora.$1, minute: hora.$2);
      _cargando = false;
    });
  }

  Future<void> _toggle(bool valor) async {
    if (valor) {
      final permiso = await recordatorios.pedirPermiso();
      if (!permiso) {
        if (mounted) {
          _avisar(AppLocalizations.of(context)!.ajustesAvisoPermiso);
        }
        return; // el switch se queda en off
      }
      await recordatorios.programarDiario(_hora.hour, _hora.minute);
      await widget.db.guardarAjuste(ajusteRecordatorioActivo, '1');
      await widget.db
          .guardarAjuste(ajusteRecordatorioHora, horaIso(_hora.hour, _hora.minute));
      if (!mounted) return;
      setState(() => _activo = true);
    } else {
      await recordatorios.cancelar();
      await widget.db.guardarAjuste(ajusteRecordatorioActivo, '0');
      if (!mounted) return;
      setState(() => _activo = false);
    }
  }

  Future<void> _cambiarHora() async {
    final elegida = await showTimePicker(context: context, initialTime: _hora);
    if (elegida == null) return;
    await widget.db
        .guardarAjuste(ajusteRecordatorioHora, horaIso(elegida.hour, elegida.minute));
    if (_activo) {
      await recordatorios.programarDiario(elegida.hour, elegida.minute);
    }
    if (!mounted) return;
    setState(() => _hora = elegida);
  }

  void _avisar(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> _abrirEnlace(String url) async {
    if (url.isEmpty) return;
    try {
      final ok = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) {
        _avisar(AppLocalizations.of(context)!.avisoNoAbrirEnlace);
      }
    } catch (_) {
      if (mounted) _avisar(AppLocalizations.of(context)!.avisoNoAbrirEnlace);
    }
  }

  Future<void> _apoyar() => _abrirEnlace(kKofiUrl);

  Future<void> _exportar() async {
    final l = AppLocalizations.of(context)!;
    try {
      final json = await exportarBackupJson(widget.db);
      final dir = await getTemporaryDirectory();
      final ruta = p.join(dir.path, nombreArchivoBackup());
      await File(ruta).writeAsString(json);
      await Share.shareXFiles(
        [XFile(ruta, mimeType: 'application/json')],
        subject: l.backupShareSubject,
      );
    } catch (_) {
      if (mounted) _avisar(l.backupErrorCrear);
    }
  }

  Future<void> _restaurar() async {
    final l = AppLocalizations.of(context)!;
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
      withData: true,
    );
    if (res == null || res.files.isEmpty) return;
    final bytes = res.files.first.bytes;
    if (bytes == null) {
      _avisar(l.backupErrorLeer);
      return;
    }
    if (!mounted) return;
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.restaurarTitulo),
        content: Text(l.restaurarCuerpo),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancelar),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.restaurarBoton),
          ),
        ],
      ),
    );
    if (confirmar != true) return;
    try {
      await importarBackupJson(widget.db, utf8.decode(bytes));
      if (!mounted) return;
      await _cargar();
      _avisar(l.backupRestaurada);
    } on BackupInvalido catch (e) {
      if (mounted) _avisar(e.motivo);
    } catch (_) {
      if (mounted) _avisar(l.backupErrorRestaurar);
    }
  }

  Future<void> _borrar() async {
    final l = AppLocalizations.of(context)!;
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.borrarTitulo),
        content: Text(l.borrarCuerpo),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancelar),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.borrarTodo),
          ),
        ],
      ),
    );
    if (confirmar != true) return;
    await widget.db.borrarTodo();
    if (!mounted) return;
    _avisar(l.borradoHecho);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.ajustesTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(l.ajustesRecordatorio, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: Text(l.recordatorioDiario),
                        subtitle: Text(l.recordatorioSub),
                        value: _activo,
                        onChanged: _toggle,
                      ),
                      if (_activo)
                        ListTile(
                          leading: const Icon(Icons.schedule),
                          title: Text(l.hora),
                          trailing: Text(
                            _hora.format(context),
                            style: theme.textTheme.titleMedium,
                          ),
                          onTap: _cambiarHora,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(l.ajustesApariencia, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                ValueListenableBuilder<Apariencia>(
                  valueListenable: apariencia,
                  builder: (context, ap, _) {
                    final escalaSel = escalasTexto.reduce((a, b) =>
                        (a - ap.escala).abs() <= (b - ap.escala).abs() ? a : b);
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l.ajustesTema,
                                style: theme.textTheme.titleSmall),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: SegmentedButton<ThemeMode>(
                                showSelectedIcon: false,
                                segments: [
                                  ButtonSegment(
                                      value: ThemeMode.light,
                                      label: Text(l.temaClaro)),
                                  ButtonSegment(
                                      value: ThemeMode.system,
                                      label: Text(l.temaAuto)),
                                  ButtonSegment(
                                      value: ThemeMode.dark,
                                      label: Text(l.temaOscuro)),
                                ],
                                selected: {ap.modo},
                                onSelectionChanged: (s) =>
                                    apariencia.cambiarModo(widget.db, s.first),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(l.tamanoTexto,
                                style: theme.textTheme.titleSmall),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: double.infinity,
                              child: SegmentedButton<double>(
                                showSelectedIcon: false,
                                segments: [
                                  for (final e in escalasTexto)
                                    ButtonSegment(
                                        value: e,
                                        label: Text(e <= 1.0
                                            ? l.escalaNormal
                                            : (e < 1.3
                                                ? l.escalaGrande
                                                : l.escalaMuyGrande))),
                                ],
                                selected: {escalaSel},
                                onSelectionChanged: (s) => apariencia
                                    .cambiarEscala(widget.db, s.first),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(l.ajustesIdioma,
                                style: theme.textTheme.titleSmall),
                            const SizedBox(height: 8),
                            DropdownButton<String>(
                              isExpanded: true,
                              value: ajusteDesdeLocale(ap.idioma),
                              items: [
                                DropdownMenuItem(
                                  value: 'auto',
                                  child: Text(l.ajustesIdiomaAuto),
                                ),
                                for (final c in idiomasSoportados)
                                  DropdownMenuItem(
                                    value: c,
                                    child: Text(nombreIdioma(c)),
                                  ),
                              ],
                              onChanged: (c) => apariencia.cambiarIdioma(
                                  widget.db, localeDesdeAjuste(c)),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                Text(l.ajustesTusDatos, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Card(
                  child: ListTile(
                    leading:
                        Icon(Icons.delete_outline, color: theme.colorScheme.error),
                    title: Text(
                      l.borrarMisDatos,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                    subtitle: Text(l.noSePuedeDeshacer),
                    onTap: _borrar,
                  ),
                ),
                const SizedBox(height: 24),
                Text(l.ajustesCopia, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.save_alt,
                            color: theme.colorScheme.primary),
                        title: Text(l.exportarCopia),
                        subtitle: Text(l.exportarSub),
                        onTap: _exportar,
                      ),
                      ListTile(
                        leading: Icon(Icons.restore,
                            color: theme.colorScheme.primary),
                        title: Text(l.restaurarCopia),
                        subtitle: Text(l.restaurarSub),
                        onTap: _restaurar,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l.copiaNota,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 24),
                Text(l.ajustesApoyar, style: theme.textTheme.titleMedium),
                const SizedBox(height: 4),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.favorite_outline,
                                color: theme.colorScheme.primary),
                            const SizedBox(width: 10),
                            Text(l.apoyarTitulo,
                                style: theme.textTheme.titleSmall),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l.apoyarCuerpo,
                          style: theme.textTheme.bodyMedium,
                        ),
                        if (kKofiUrl.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          FilledButton.icon(
                            onPressed: _apoyar,
                            icon: const Icon(Icons.coffee_outlined),
                            label: Text(l.apoyarBoton),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(l.ajustesAcercaDe, style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(l.acercaVersion(_version),
                    style: theme.textTheme.bodyLarge),
                const SizedBox(height: 8),
                Text(
                  l.acercaLocal,
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Text(l.acercaNoMedico, style: theme.textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(
                  l.acercaDescripcion,
                  style: theme.textTheme.bodyMedium,
                ),
                if (kPrivacidadUrl.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => _abrirEnlace(kPrivacidadUrl),
                      icon: const Icon(Icons.privacy_tip_outlined),
                      label: Text(l.acercaPrivacidad),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}
