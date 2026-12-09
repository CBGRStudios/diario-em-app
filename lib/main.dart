import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'data/db.dart';
import 'notificaciones/recordatorios.dart';
import 'ui/apariencia.dart';
import 'ui/pantalla_principal.dart';
import 'ui/tema.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = await AppDb.abrir();
  await recordatorios.init();
  await apariencia.cargar(db);
  runApp(DiarioEmApp(db: db));
}

/// Raíz de la app. Tema claro y oscuro con el mismo color semilla; el modo
/// (claro/oscuro/automático) y la escala del texto los elige la persona en
/// Ajustes y se guardan. La navegación vive en la barra inferior de
/// [PantallaPrincipal].
class DiarioEmApp extends StatelessWidget {
  const DiarioEmApp({super.key, required this.db});

  final AppDb db;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Apariencia>(
      valueListenable: apariencia,
      builder: (context, ap, _) {
        return MaterialApp(
          title: 'Diario EM',
          debugShowCheckedModeBanner: false,
          theme: temaDiarioEm(Brightness.light),
          darkTheme: temaDiarioEm(Brightness.dark),
          themeMode: ap.modo,
          locale: ap.idioma,
          localizationsDelegates: delegadosL10n,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) {
            final mq = MediaQuery.of(context);
            return MediaQuery(
              data: mq.copyWith(textScaler: TextScaler.linear(ap.escala)),
              child: child!,
            );
          },
          home: PantallaPrincipal(db: db),
        );
      },
    );
  }
}
