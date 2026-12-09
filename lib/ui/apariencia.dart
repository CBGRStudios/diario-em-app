import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:material_ui/material_ui.dart';

import '../data/db.dart';
import '../l10n/app_localizations.dart';

/// Delegados de localización de la app. Se usan los `Global…Localizations` de
/// `material_ui` (el fork que usa la app), no los de `flutter_localizations`:
/// el `MaterialApp` de material_ui solo reconoce los suyos. La lista generada
/// `AppLocalizations.localizationsDelegates` usa los de flutter y no vale aquí.
/// El Material de material_ui exige además un CupertinoLocalizations del propio
/// ecosistema (`cupertino_ui`); el de flutter_localizations no lo satisface.
/// WidgetsLocalizations lo cubre el fallback por defecto para todos los locales.
final List<LocalizationsDelegate<dynamic>> delegadosL10n = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

/// Preferencias de apariencia: tema (claro/oscuro/automático) y escala del
/// texto (accesibilidad, SPEC §10 — fatiga visual, fotosensibilidad). Se
/// guardan como ajustes clave-valor (sobreviven a la copia de seguridad y no
/// se van con «borrar mis datos», son preferencias, no datos de EM).

/// Clave de ajuste del tema: 'claro' | 'oscuro' | 'auto'.
const String ajusteTema = 'tema';

/// Clave de ajuste de la escala de texto (p. ej. '1.0').
const String ajusteEscalaTexto = 'escala_texto';

/// Clave de ajuste del idioma: código ISO ('es','en'…) o 'auto' (seguir al
/// sistema).
const String ajusteIdioma = 'idioma';

/// Idiomas que ofrece la app (deben coincidir con los .arb de `lib/l10n/`).
const List<String> idiomasSoportados = ['es', 'en', 'fr', 'de', 'it', 'pt'];

/// Nombre de cada idioma en su propia lengua (endónimo), como se muestra en el
/// selector.
String nombreIdioma(String codigo) => switch (codigo) {
      'es' => 'Español',
      'en' => 'English',
      'fr' => 'Français',
      'de' => 'Deutsch',
      'it' => 'Italiano',
      'pt' => 'Português',
      _ => codigo,
    };

/// Locale a partir del ajuste guardado. 'auto', vacío o desconocido → null
/// (la app sigue el idioma del sistema).
Locale? localeDesdeAjuste(String? valor) {
  if (valor == null || valor.isEmpty || valor == 'auto') return null;
  return idiomasSoportados.contains(valor) ? Locale(valor) : null;
}

/// Texto guardado para un locale. null → 'auto'.
String ajusteDesdeLocale(Locale? locale) => locale?.languageCode ?? 'auto';

/// Escalas ofrecidas (Normal / Grande / Muy grande).
const List<double> escalasTexto = [1.0, 1.15, 1.3];

/// Etiqueta corta de una escala.
String etiquetaEscala(double e) {
  if (e <= 1.0) return 'Normal';
  if (e < 1.3) return 'Grande';
  return 'Muy grande';
}

/// Lee el modo de tema de su ajuste (por defecto, el del sistema).
ThemeMode modoDesdeAjuste(String? valor) => switch (valor) {
      'claro' => ThemeMode.light,
      'oscuro' => ThemeMode.dark,
      _ => ThemeMode.system,
    };

/// Texto guardado para un modo de tema.
String ajusteDesdeModo(ThemeMode modo) => switch (modo) {
      ThemeMode.light => 'claro',
      ThemeMode.dark => 'oscuro',
      ThemeMode.system => 'auto',
    };

/// Lee la escala de su ajuste, acotada a un rango sensato.
double escalaDesdeAjuste(String? valor) {
  final v = double.tryParse(valor ?? '');
  if (v == null) return 1.0;
  return v.clamp(1.0, 1.3);
}

/// Estado de apariencia (inmutable).
class Apariencia {
  final ThemeMode modo;
  final double escala;

  /// Idioma elegido; null = seguir al sistema.
  final Locale? idioma;

  const Apariencia(
      {this.modo = ThemeMode.system, this.escala = 1.0, this.idioma});

  /// Conserva el idioma salvo que se cambie explícitamente (modo/escala no lo
  /// tocan). Para volver a «automático» se construye con idioma: null.
  Apariencia copiarCon({ThemeMode? modo, double? escala}) => Apariencia(
      modo: modo ?? this.modo, escala: escala ?? this.escala, idioma: idioma);
}

/// Controlador global de apariencia. La raíz de la app escucha y se reconstruye
/// al cambiar; Ajustes lo cambia y persiste. Único como [recordatorios].
class ControladorApariencia extends ValueNotifier<Apariencia> {
  ControladorApariencia() : super(const Apariencia());

  /// Carga las preferencias guardadas (al arrancar).
  Future<void> cargar(AppDb db) async {
    final modo = modoDesdeAjuste(await db.leerAjuste(ajusteTema));
    final escala = escalaDesdeAjuste(await db.leerAjuste(ajusteEscalaTexto));
    final idioma = localeDesdeAjuste(await db.leerAjuste(ajusteIdioma));
    value = Apariencia(modo: modo, escala: escala, idioma: idioma);
  }

  Future<void> cambiarModo(AppDb db, ThemeMode modo) async {
    await db.guardarAjuste(ajusteTema, ajusteDesdeModo(modo));
    value = value.copiarCon(modo: modo);
  }

  Future<void> cambiarEscala(AppDb db, double escala) async {
    await db.guardarAjuste(ajusteEscalaTexto, escala.toString());
    value = value.copiarCon(escala: escala);
  }

  /// Cambia el idioma (null = automático/sistema) y lo persiste.
  Future<void> cambiarIdioma(AppDb db, Locale? idioma) async {
    await db.guardarAjuste(ajusteIdioma, ajusteDesdeLocale(idioma));
    value = Apariencia(modo: value.modo, escala: value.escala, idioma: idioma);
  }
}

/// Instancia única (la usa la raíz de la app y la pantalla de ajustes).
final ControladorApariencia apariencia = ControladorApariencia();
