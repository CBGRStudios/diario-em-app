import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../data/db.dart';
import 'pantalla_historial.dart';
import 'pantalla_hoy.dart';
import 'pantalla_informe.dart';
import 'pantalla_mas.dart';

/// Contenedor con la barra de navegación inferior. Cada pestaña es una pantalla
/// con su propia barra superior; la de abajo se queda fija. Al cambiar de
/// pestaña se reconstruye la pantalla, así Historial e Informe reflejan siempre
/// lo último registrado (la base es local, consultar es inmediato).
class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  int _indice = 0;

  Widget _pantalla(int i) {
    switch (i) {
      case 1:
        return PantallaHistorial(db: widget.db);
      case 2:
        return PantallaInforme(db: widget.db);
      case 3:
        return PantallaMas(db: widget.db);
      default:
        return PantallaHoy(db: widget.db);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        child: KeyedSubtree(
          key: ValueKey(_indice),
          child: _pantalla(_indice),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (i) => setState(() => _indice = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.today_outlined),
            selectedIcon: const Icon(Icons.today),
            label: l.navHoy,
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: l.navHistorial,
          ),
          NavigationDestination(
            icon: const Icon(Icons.description_outlined),
            selectedIcon: const Icon(Icons.description),
            label: l.navInforme,
          ),
          NavigationDestination(
            icon: const Icon(Icons.more_horiz),
            label: l.navMas,
          ),
        ],
      ),
    );
  }
}
