import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../data/db.dart';
import 'pantalla_ajustes.dart';
import 'pantalla_asociaciones.dart';
import 'pantalla_caidas.dart';
import 'pantalla_citas.dart';
import 'pantalla_diario.dart';
import 'pantalla_dolor.dart';
import 'pantalla_equipo.dart';
import 'pantalla_fatiga.dart';
import 'pantalla_inyeccion.dart';
import 'pantalla_medicacion.dart';
import 'pantalla_pdds.dart';
import 'pantalla_preguntas.dart';
import 'pantalla_sueno.dart';
import 'pantalla_urgencias.dart';
import 'pantalla_vejiga_intestino.dart';

/// Pestaña «Más»: lo que no es del día a día (medicación, equipo de atención y
/// ajustes), como una lista de accesos en vez del antiguo menú de tres puntos.
class PantallaMas extends StatelessWidget {
  const PantallaMas({super.key, required this.db});

  final AppDb db;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.navMas)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Acceso(
              icono: Icons.menu_book_outlined,
              titulo: l.masDiario,
              subtitulo: l.masDiarioSub,
              destino: PantallaDiario(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.bedtime_outlined,
              titulo: l.sueno,
              subtitulo: l.masSuenoSub,
              destino: PantallaSueno(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.battery_charging_full_outlined,
              titulo: l.fatigaMfis5,
              subtitulo: l.masFatigaSub,
              destino: PantallaFatiga(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.accessible_outlined,
              titulo: l.discapacidadPdds,
              subtitulo: l.masPddsSub,
              destino: PantallaPdds(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.healing_outlined,
              titulo: l.vejigaIntestino,
              subtitulo: l.masVbSub,
              destino: PantallaVejigaIntestino(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.personal_injury_outlined,
              titulo: l.caidas,
              subtitulo: l.masCaidasSub,
              destino: PantallaCaidas(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.accessibility_new,
              titulo: l.mapaDolor,
              subtitulo: l.masDolorSub,
              destino: PantallaDolor(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.medication_outlined,
              titulo: l.masMedicacion,
              subtitulo: l.masMedicacionSub,
              destino: PantallaMedicacion(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.vaccines_outlined,
              titulo: l.masInyeccion,
              subtitulo: l.masInyeccionSub,
              destino: PantallaInyeccion(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.event_outlined,
              titulo: l.masCitas,
              subtitulo: l.masCitasSub,
              destino: PantallaCitas(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.help_outline,
              titulo: l.masPreguntas,
              subtitulo: l.masPreguntasSub,
              destino: PantallaPreguntas(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.groups_outlined,
              titulo: l.masEquipo,
              subtitulo: l.masEquipoSub,
              destino: PantallaEquipo(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.medical_services_outlined,
              titulo: l.masUrgencias,
              subtitulo: l.masUrgenciasSub,
              destino: PantallaUrgencias(db: db),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.diversity_1_outlined,
              titulo: l.masAsociaciones,
              subtitulo: l.masAsociacionesSub,
              destino: const PantallaAsociaciones(),
            ),
            const SizedBox(height: 10),
            _Acceso(
              icono: Icons.settings_outlined,
              titulo: l.ajustesTitulo,
              subtitulo: l.masAjustesSub,
              destino: PantallaAjustes(db: db),
            ),
          ],
        ),
      ),
    );
  }
}

class _Acceso extends StatelessWidget {
  const _Acceso({
    required this.icono,
    required this.titulo,
    required this.subtitulo,
    required this.destino,
  });

  final IconData icono;
  final String titulo;
  final String subtitulo;
  final Widget destino;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => destino),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icono, color: theme.colorScheme.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titulo, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      subtitulo,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: theme.colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}
