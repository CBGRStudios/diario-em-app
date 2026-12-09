import 'package:material_ui/material_ui.dart';

/// Tema de Diario EM. Un único color semilla (teal sereno de marca) genera el
/// esquema claro y oscuro, con tipografía propia (Plus Jakarta Sans). Pensado
/// para fatiga y niebla mental: tarjetas redondeadas con borde fino, objetivos
/// táctiles amplios y buen contraste.
const Color semillaMarca = Color(0xFF00696E); // #00696E
const String _fuente = 'Plus Jakarta Sans';

ThemeData temaDiarioEm(Brightness brillo) {
  final esquema = ColorScheme.fromSeed(
    seedColor: semillaMarca,
    brightness: brillo,
  );
  final base = ThemeData(
    colorScheme: esquema,
    brightness: brillo,
    fontFamily: _fuente,
  );

  // Titulares algo más marcados y apretados; cuerpo con la fuente nueva.
  final texto = base.textTheme.copyWith(
    headlineSmall: base.textTheme.headlineSmall
        ?.copyWith(fontWeight: FontWeight.w700, letterSpacing: -0.3),
    titleLarge: base.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
    titleMedium:
        base.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
    titleSmall: base.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
    labelLarge: base.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
  );

  final bordes = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  );

  return base.copyWith(
    textTheme: texto,
    scaffoldBackgroundColor: esquema.surface,
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: esquema.surface,
      foregroundColor: esquema.onSurface,
      scrolledUnderElevation: 2,
      titleTextStyle: texto.titleLarge?.copyWith(color: esquema.onSurface),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: esquema.surfaceContainerLow,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: esquema.outlineVariant.withValues(alpha: 0.5)),
      ),
      clipBehavior: Clip.antiAlias,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(shape: bordes),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(shape: bordes),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    // Campos de texto rellenos y redondeados en toda la app.
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: esquema.primary, width: 2),
      ),
    ),
  );
}
