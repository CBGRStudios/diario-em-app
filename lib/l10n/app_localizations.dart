import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('pt'),
  ];

  /// No description provided for @navHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get navHoy;

  /// No description provided for @navHistorial.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get navHistorial;

  /// No description provided for @navInforme.
  ///
  /// In es, this message translates to:
  /// **'Informe'**
  String get navInforme;

  /// No description provided for @navMas.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get navMas;

  /// No description provided for @ajustesIdioma.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get ajustesIdioma;

  /// No description provided for @ajustesIdiomaAuto.
  ///
  /// In es, this message translates to:
  /// **'Automático (sistema)'**
  String get ajustesIdiomaAuto;

  /// No description provided for @checkinGuardado.
  ///
  /// In es, this message translates to:
  /// **'Check-in de hoy guardado'**
  String get checkinGuardado;

  /// No description provided for @hoyComoEstas.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo estás hoy?'**
  String get hoyComoEstas;

  /// No description provided for @hoyTodoAnotado.
  ///
  /// In es, this message translates to:
  /// **'Todo anotado por hoy'**
  String get hoyTodoAnotado;

  /// No description provided for @hoyCheckinTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tu check-in de hoy'**
  String get hoyCheckinTitulo;

  /// No description provided for @hoyCheckinSubtitulo.
  ///
  /// In es, this message translates to:
  /// **'Ánimo, fatiga y una nota. Un toque.'**
  String get hoyCheckinSubtitulo;

  /// No description provided for @hoyHacerCheckin.
  ///
  /// In es, this message translates to:
  /// **'Hacer el check-in'**
  String get hoyHacerCheckin;

  /// No description provided for @hoyEditarCheckin.
  ///
  /// In es, this message translates to:
  /// **'Editar el check-in de hoy'**
  String get hoyEditarCheckin;

  /// No description provided for @hoySintomasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Síntomas de hoy'**
  String get hoySintomasTitulo;

  /// No description provided for @hoyTocaRegistrar.
  ///
  /// In es, this message translates to:
  /// **'Toca para registrar'**
  String get hoyTocaRegistrar;

  /// No description provided for @hoySintomasRegistrados.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 registrado} other{{count} registrados}}'**
  String hoySintomasRegistrados(int count);

  /// No description provided for @hoyBroteTitulo.
  ///
  /// In es, this message translates to:
  /// **'Registrar un brote'**
  String get hoyBroteTitulo;

  /// No description provided for @hoyBroteSubtitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Un síntoma nuevo o que va a peor?'**
  String get hoyBroteSubtitulo;

  /// No description provided for @hoyRachaEmpieza.
  ///
  /// In es, this message translates to:
  /// **'Empieza tu racha hoy'**
  String get hoyRachaEmpieza;

  /// No description provided for @hoyRacha.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Racha de 1 día} other{Racha de {count} días}}'**
  String hoyRacha(int count);

  /// No description provided for @hoyPatronesTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tus patrones'**
  String get hoyPatronesTitulo;

  /// No description provided for @hoyPatronesProgreso.
  ///
  /// In es, this message translates to:
  /// **'Llevas {dias} de {min} días con check-in. Sigue registrando y aquí verás posibles relaciones (por ejemplo, entre el calor y tu fatiga).'**
  String hoyPatronesProgreso(int dias, int min);

  /// No description provided for @hoyPatronesSinRelaciones.
  ///
  /// In es, this message translates to:
  /// **'Con tus {dias} días registrados, de momento no hay relaciones claras en tus datos.'**
  String hoyPatronesSinRelaciones(int dias);

  /// No description provided for @hoyPatronesSegun.
  ///
  /// In es, this message translates to:
  /// **'Relación {fuerza}, según {n} días.'**
  String hoyPatronesSegun(String fuerza, int n);

  /// No description provided for @hoyRelacionFuerte.
  ///
  /// In es, this message translates to:
  /// **'fuerte'**
  String get hoyRelacionFuerte;

  /// No description provided for @hoyRelacionModerada.
  ///
  /// In es, this message translates to:
  /// **'moderada'**
  String get hoyRelacionModerada;

  /// No description provided for @hoyPatronesAviso.
  ///
  /// In es, this message translates to:
  /// **'Son posibles relaciones en tus datos, no causas. Coméntalas con tu neurólogo.'**
  String get hoyPatronesAviso;

  /// No description provided for @ajustesTitulo.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get ajustesTitulo;

  /// No description provided for @ajustesRecordatorio.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio'**
  String get ajustesRecordatorio;

  /// No description provided for @recordatorioDiario.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio diario de medicación'**
  String get recordatorioDiario;

  /// No description provided for @recordatorioSub.
  ///
  /// In es, this message translates to:
  /// **'Un aviso al día, en el dispositivo'**
  String get recordatorioSub;

  /// No description provided for @hora.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get hora;

  /// No description provided for @ajustesAvisoPermiso.
  ///
  /// In es, this message translates to:
  /// **'Activa las notificaciones de la app en los ajustes del teléfono para usar el recordatorio.'**
  String get ajustesAvisoPermiso;

  /// No description provided for @ajustesApariencia.
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get ajustesApariencia;

  /// No description provided for @ajustesTema.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get ajustesTema;

  /// No description provided for @temaClaro.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get temaClaro;

  /// No description provided for @temaAuto.
  ///
  /// In es, this message translates to:
  /// **'Auto'**
  String get temaAuto;

  /// No description provided for @temaOscuro.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get temaOscuro;

  /// No description provided for @tamanoTexto.
  ///
  /// In es, this message translates to:
  /// **'Tamaño del texto'**
  String get tamanoTexto;

  /// No description provided for @escalaNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get escalaNormal;

  /// No description provided for @escalaGrande.
  ///
  /// In es, this message translates to:
  /// **'Grande'**
  String get escalaGrande;

  /// No description provided for @escalaMuyGrande.
  ///
  /// In es, this message translates to:
  /// **'Muy grande'**
  String get escalaMuyGrande;

  /// No description provided for @ajustesTusDatos.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get ajustesTusDatos;

  /// No description provided for @borrarMisDatos.
  ///
  /// In es, this message translates to:
  /// **'Borrar todos mis datos'**
  String get borrarMisDatos;

  /// No description provided for @noSePuedeDeshacer.
  ///
  /// In es, this message translates to:
  /// **'No se puede deshacer'**
  String get noSePuedeDeshacer;

  /// No description provided for @borrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar todos tus datos?'**
  String get borrarTitulo;

  /// No description provided for @borrarCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Se borrarán tus check-ins, síntomas, brotes, medicación y contactos de este dispositivo. No se puede deshacer.'**
  String get borrarCuerpo;

  /// No description provided for @cancelar.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelar;

  /// No description provided for @borrarTodo.
  ///
  /// In es, this message translates to:
  /// **'Borrar todo'**
  String get borrarTodo;

  /// No description provided for @borradoHecho.
  ///
  /// In es, this message translates to:
  /// **'Se han borrado todos tus datos'**
  String get borradoHecho;

  /// No description provided for @ajustesCopia.
  ///
  /// In es, this message translates to:
  /// **'Copia de seguridad'**
  String get ajustesCopia;

  /// No description provided for @exportarCopia.
  ///
  /// In es, this message translates to:
  /// **'Exportar copia'**
  String get exportarCopia;

  /// No description provided for @exportarSub.
  ///
  /// In es, this message translates to:
  /// **'Guarda tus datos en un archivo'**
  String get exportarSub;

  /// No description provided for @restaurarCopia.
  ///
  /// In es, this message translates to:
  /// **'Restaurar copia'**
  String get restaurarCopia;

  /// No description provided for @restaurarSub.
  ///
  /// In es, this message translates to:
  /// **'Reemplaza tus datos con los de un archivo'**
  String get restaurarSub;

  /// No description provided for @copiaNota.
  ///
  /// In es, this message translates to:
  /// **'Como todo se guarda solo en este móvil, exporta de vez en cuando para no perder tu historial si cambias de teléfono.'**
  String get copiaNota;

  /// No description provided for @backupShareSubject.
  ///
  /// In es, this message translates to:
  /// **'Copia de Diario EM'**
  String get backupShareSubject;

  /// No description provided for @backupErrorCrear.
  ///
  /// In es, this message translates to:
  /// **'No se pudo crear la copia.'**
  String get backupErrorCrear;

  /// No description provided for @backupErrorLeer.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer el archivo.'**
  String get backupErrorLeer;

  /// No description provided for @restaurarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Restaurar esta copia?'**
  String get restaurarTitulo;

  /// No description provided for @restaurarCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Se reemplazarán tus datos actuales por los de la copia. No se puede deshacer.'**
  String get restaurarCuerpo;

  /// No description provided for @restaurarBoton.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get restaurarBoton;

  /// No description provided for @backupRestaurada.
  ///
  /// In es, this message translates to:
  /// **'Copia restaurada.'**
  String get backupRestaurada;

  /// No description provided for @backupErrorRestaurar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo restaurar la copia.'**
  String get backupErrorRestaurar;

  /// No description provided for @avisoNoAbrirEnlace.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el enlace.'**
  String get avisoNoAbrirEnlace;

  /// No description provided for @ajustesApoyar.
  ///
  /// In es, this message translates to:
  /// **'Apoyar'**
  String get ajustesApoyar;

  /// No description provided for @apoyarTitulo.
  ///
  /// In es, this message translates to:
  /// **'Apoya el desarrollo'**
  String get apoyarTitulo;

  /// No description provided for @apoyarCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Diario EM es gratis y seguirá siéndolo. Si te ayuda y te apetece, puedes invitar a un café para sostener el desarrollo. Es del todo opcional y no desbloquea nada.'**
  String get apoyarCuerpo;

  /// No description provided for @apoyarBoton.
  ///
  /// In es, this message translates to:
  /// **'Invitar a un café'**
  String get apoyarBoton;

  /// No description provided for @ajustesAcercaDe.
  ///
  /// In es, this message translates to:
  /// **'Acerca de'**
  String get ajustesAcercaDe;

  /// No description provided for @acercaVersion.
  ///
  /// In es, this message translates to:
  /// **'Diario EM · versión {version}'**
  String acercaVersion(String version);

  /// No description provided for @acercaLocal.
  ///
  /// In es, this message translates to:
  /// **'Todo lo que registras se guarda solo en este dispositivo: sin cuenta, sin servidor y sin enviar nada a internet. Si desinstalas la app o borras sus datos, se pierden.'**
  String get acercaLocal;

  /// No description provided for @acercaNoMedico.
  ///
  /// In es, this message translates to:
  /// **'No es un dispositivo médico.'**
  String get acercaNoMedico;

  /// No description provided for @acercaDescripcion.
  ///
  /// In es, this message translates to:
  /// **'Diario EM es un diario para seguir tu día a día y llevarlo a la consulta; no es un diagnóstico ni sustituye a tu equipo médico.'**
  String get acercaDescripcion;

  /// No description provided for @acercaPrivacidad.
  ///
  /// In es, this message translates to:
  /// **'Política de privacidad'**
  String get acercaPrivacidad;

  /// No description provided for @animoMal.
  ///
  /// In es, this message translates to:
  /// **'Mal'**
  String get animoMal;

  /// No description provided for @animoRegular.
  ///
  /// In es, this message translates to:
  /// **'Regular'**
  String get animoRegular;

  /// No description provided for @animoBien.
  ///
  /// In es, this message translates to:
  /// **'Bien'**
  String get animoBien;

  /// No description provided for @fatigaNada.
  ///
  /// In es, this message translates to:
  /// **'Nada'**
  String get fatigaNada;

  /// No description provided for @fatigaPoca.
  ///
  /// In es, this message translates to:
  /// **'Poca'**
  String get fatigaPoca;

  /// No description provided for @fatigaMedia.
  ///
  /// In es, this message translates to:
  /// **'Media'**
  String get fatigaMedia;

  /// No description provided for @fatigaMucha.
  ///
  /// In es, this message translates to:
  /// **'Mucha'**
  String get fatigaMucha;

  /// No description provided for @calorNada.
  ///
  /// In es, this message translates to:
  /// **'Nada'**
  String get calorNada;

  /// No description provided for @calorAlgo.
  ///
  /// In es, this message translates to:
  /// **'Algo'**
  String get calorAlgo;

  /// No description provided for @calorBastante.
  ///
  /// In es, this message translates to:
  /// **'Bastante'**
  String get calorBastante;

  /// No description provided for @calorMucho.
  ///
  /// In es, this message translates to:
  /// **'Mucho'**
  String get calorMucho;

  /// No description provided for @etqFatiga.
  ///
  /// In es, this message translates to:
  /// **'Fatiga'**
  String get etqFatiga;

  /// No description provided for @etqCalor.
  ///
  /// In es, this message translates to:
  /// **'Calor'**
  String get etqCalor;

  /// No description provided for @rango30.
  ///
  /// In es, this message translates to:
  /// **'30 días'**
  String get rango30;

  /// No description provided for @rango90.
  ///
  /// In es, this message translates to:
  /// **'90 días'**
  String get rango90;

  /// No description provided for @rango6meses.
  ///
  /// In es, this message translates to:
  /// **'6 meses'**
  String get rango6meses;

  /// No description provided for @rango1ano.
  ///
  /// In es, this message translates to:
  /// **'1 año'**
  String get rango1ano;

  /// No description provided for @rangoTodo.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get rangoTodo;

  /// No description provided for @histVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay nada que mostrar'**
  String get histVacioTitulo;

  /// No description provided for @histVacioCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Haz tu check-in unos días y aquí verás cómo evolucionas.'**
  String get histVacioCuerpo;

  /// No description provided for @histTendencias.
  ///
  /// In es, this message translates to:
  /// **'Tendencias'**
  String get histTendencias;

  /// No description provided for @histFatigaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Fatiga (0 nada – 3 mucha)'**
  String get histFatigaTitulo;

  /// No description provided for @histAnimoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Ánimo (0 mal – 2 bien)'**
  String get histAnimoTitulo;

  /// No description provided for @histSintomasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Síntomas (0 – 3)'**
  String get histSintomasTitulo;

  /// No description provided for @histDiasRegistrados.
  ///
  /// In es, this message translates to:
  /// **'Días registrados'**
  String get histDiasRegistrados;

  /// No description provided for @histBrotes.
  ///
  /// In es, this message translates to:
  /// **'Brotes'**
  String get histBrotes;

  /// No description provided for @histNSintomas.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 síntoma} other{{count} síntomas}}'**
  String histNSintomas(int count);

  /// No description provided for @informeTitulo.
  ///
  /// In es, this message translates to:
  /// **'Informe para el neurólogo'**
  String get informeTitulo;

  /// No description provided for @informeEligePeriodo.
  ///
  /// In es, this message translates to:
  /// **'Elige el periodo'**
  String get informeEligePeriodo;

  /// No description provided for @informeQueIncluir.
  ///
  /// In es, this message translates to:
  /// **'Qué incluir'**
  String get informeQueIncluir;

  /// No description provided for @informeIncluira.
  ///
  /// In es, this message translates to:
  /// **'El informe incluirá'**
  String get informeIncluira;

  /// No description provided for @informeResumenPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Resumen del periodo'**
  String get informeResumenPeriodo;

  /// No description provided for @tituloSintomas.
  ///
  /// In es, this message translates to:
  /// **'Síntomas'**
  String get tituloSintomas;

  /// No description provided for @mapaDolor.
  ///
  /// In es, this message translates to:
  /// **'Mapa del dolor'**
  String get mapaDolor;

  /// No description provided for @posiblesBrotes.
  ///
  /// In es, this message translates to:
  /// **'Posibles brotes'**
  String get posiblesBrotes;

  /// No description provided for @caidas.
  ///
  /// In es, this message translates to:
  /// **'Caídas'**
  String get caidas;

  /// No description provided for @medicacionAdherencia.
  ///
  /// In es, this message translates to:
  /// **'Medicación y adherencia'**
  String get medicacionAdherencia;

  /// No description provided for @sueno.
  ///
  /// In es, this message translates to:
  /// **'Sueño'**
  String get sueno;

  /// No description provided for @fatigaMfis5.
  ///
  /// In es, this message translates to:
  /// **'Fatiga (MFIS-5)'**
  String get fatigaMfis5;

  /// No description provided for @discapacidadPdds.
  ///
  /// In es, this message translates to:
  /// **'Discapacidad (PDDS)'**
  String get discapacidadPdds;

  /// No description provided for @vejigaIntestino.
  ///
  /// In es, this message translates to:
  /// **'Vejiga e intestino'**
  String get vejigaIntestino;

  /// No description provided for @misPreguntas.
  ///
  /// In es, this message translates to:
  /// **'Mis preguntas'**
  String get misPreguntas;

  /// No description provided for @informePreguntasPendientes.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 pendiente, al final} other{{count} pendientes, al final}}'**
  String informePreguntasPendientes(int count);

  /// No description provided for @informeGenerando.
  ///
  /// In es, this message translates to:
  /// **'Generando…'**
  String get informeGenerando;

  /// No description provided for @informeGenerar.
  ///
  /// In es, this message translates to:
  /// **'Generar PDF y compartir'**
  String get informeGenerar;

  /// No description provided for @informeVacioPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay nada registrado en este periodo.'**
  String get informeVacioPeriodo;

  /// No description provided for @informeErrorPdf.
  ///
  /// In es, this message translates to:
  /// **'No se pudo generar el PDF.'**
  String get informeErrorPdf;

  /// No description provided for @previoDiasCheckin.
  ///
  /// In es, this message translates to:
  /// **'Días con check-in'**
  String get previoDiasCheckin;

  /// No description provided for @previoAnimoMedio.
  ///
  /// In es, this message translates to:
  /// **'Ánimo medio'**
  String get previoAnimoMedio;

  /// No description provided for @previoFatigaMedia.
  ///
  /// In es, this message translates to:
  /// **'Fatiga media'**
  String get previoFatigaMedia;

  /// No description provided for @previoSintomasDistintos.
  ///
  /// In es, this message translates to:
  /// **'Síntomas distintos'**
  String get previoSintomasDistintos;

  /// No description provided for @previoDiasDolor.
  ///
  /// In es, this message translates to:
  /// **'Días con dolor'**
  String get previoDiasDolor;

  /// No description provided for @previoMedsConToma.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos con alguna toma'**
  String get previoMedsConToma;

  /// No description provided for @previoNochesSueno.
  ///
  /// In es, this message translates to:
  /// **'Noches de sueño'**
  String get previoNochesSueno;

  /// No description provided for @previoDiasVb.
  ///
  /// In es, this message translates to:
  /// **'Días con vejiga/intestino'**
  String get previoDiasVb;

  /// No description provided for @previoDeN.
  ///
  /// In es, this message translates to:
  /// **'{a} de {b}'**
  String previoDeN(String a, String b);

  /// No description provided for @masDiario.
  ///
  /// In es, this message translates to:
  /// **'Diario'**
  String get masDiario;

  /// No description provided for @masDiarioSub.
  ///
  /// In es, this message translates to:
  /// **'Una nota libre por día, a tu aire'**
  String get masDiarioSub;

  /// No description provided for @masSuenoSub.
  ///
  /// In es, this message translates to:
  /// **'Cuándo te acuestas y te levantas, y despertares'**
  String get masSuenoSub;

  /// No description provided for @masFatigaSub.
  ///
  /// In es, this message translates to:
  /// **'Cuestionario breve del impacto de la fatiga'**
  String get masFatigaSub;

  /// No description provided for @masPddsSub.
  ///
  /// In es, this message translates to:
  /// **'Autoevaluación de tu discapacidad, 0 a 8'**
  String get masPddsSub;

  /// No description provided for @masVbSub.
  ///
  /// In es, this message translates to:
  /// **'Molestias urinarias e intestinales, en discreto'**
  String get masVbSub;

  /// No description provided for @masCaidasSub.
  ///
  /// In es, this message translates to:
  /// **'Apunta caídas y tropiezos, y si hubo lesión'**
  String get masCaidasSub;

  /// No description provided for @masDolorSub.
  ///
  /// In es, this message translates to:
  /// **'Marca en la silueta dónde y cuánto duele'**
  String get masDolorSub;

  /// No description provided for @masMedicacion.
  ///
  /// In es, this message translates to:
  /// **'Medicación'**
  String get masMedicacion;

  /// No description provided for @masMedicacionSub.
  ///
  /// In es, this message translates to:
  /// **'Tratamientos, tomas y recordatorio'**
  String get masMedicacionSub;

  /// No description provided for @masInyeccion.
  ///
  /// In es, this message translates to:
  /// **'Inyección'**
  String get masInyeccion;

  /// No description provided for @masInyeccionSub.
  ///
  /// In es, this message translates to:
  /// **'Rotación del sitio de pinchazo'**
  String get masInyeccionSub;

  /// No description provided for @masCitas.
  ///
  /// In es, this message translates to:
  /// **'Citas médicas'**
  String get masCitas;

  /// No description provided for @masCitasSub.
  ///
  /// In es, this message translates to:
  /// **'Próximas visitas, con aviso y calendario'**
  String get masCitasSub;

  /// No description provided for @masPreguntas.
  ///
  /// In es, this message translates to:
  /// **'Preguntas para la consulta'**
  String get masPreguntas;

  /// No description provided for @masPreguntasSub.
  ///
  /// In es, this message translates to:
  /// **'Apunta dudas y márcalas cuando te las respondan'**
  String get masPreguntasSub;

  /// No description provided for @masEquipo.
  ///
  /// In es, this message translates to:
  /// **'Equipo de atención'**
  String get masEquipo;

  /// No description provided for @masEquipoSub.
  ///
  /// In es, this message translates to:
  /// **'Tus contactos, con botón de llamar'**
  String get masEquipoSub;

  /// No description provided for @masUrgencias.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta de urgencias'**
  String get masUrgencias;

  /// No description provided for @masUrgenciasSub.
  ///
  /// In es, this message translates to:
  /// **'Lo imprescindible para enseñar en urgencias'**
  String get masUrgenciasSub;

  /// No description provided for @masAsociaciones.
  ///
  /// In es, this message translates to:
  /// **'Asociaciones'**
  String get masAsociaciones;

  /// No description provided for @masAsociacionesSub.
  ///
  /// In es, this message translates to:
  /// **'Asociaciones de EM en España, con llamar y web'**
  String get masAsociacionesSub;

  /// No description provided for @masAjustesSub.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio, tus datos y acerca de'**
  String get masAjustesSub;

  /// No description provided for @guardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get guardar;

  /// No description provided for @intensidadNo.
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get intensidadNo;

  /// No description provided for @intensidadLeve.
  ///
  /// In es, this message translates to:
  /// **'Leve'**
  String get intensidadLeve;

  /// No description provided for @intensidadMod.
  ///
  /// In es, this message translates to:
  /// **'Mod.'**
  String get intensidadMod;

  /// No description provided for @intensidadInt.
  ///
  /// In es, this message translates to:
  /// **'Int.'**
  String get intensidadInt;

  /// No description provided for @catNeuroMotor.
  ///
  /// In es, this message translates to:
  /// **'Neurológico y motor'**
  String get catNeuroMotor;

  /// No description provided for @catVision.
  ///
  /// In es, this message translates to:
  /// **'Visión'**
  String get catVision;

  /// No description provided for @catCognicion.
  ///
  /// In es, this message translates to:
  /// **'Cognición'**
  String get catCognicion;

  /// No description provided for @catHabla.
  ///
  /// In es, this message translates to:
  /// **'Habla y deglución'**
  String get catHabla;

  /// No description provided for @catVejigaIntimidad.
  ///
  /// In es, this message translates to:
  /// **'Vejiga, intestino e intimidad'**
  String get catVejigaIntimidad;

  /// No description provided for @catEnergiaCalor.
  ///
  /// In es, this message translates to:
  /// **'Energía y calor'**
  String get catEnergiaCalor;

  /// No description provided for @sintHormigueo.
  ///
  /// In es, this message translates to:
  /// **'Hormigueo o entumecimiento'**
  String get sintHormigueo;

  /// No description provided for @sintEspasticidad.
  ///
  /// In es, this message translates to:
  /// **'Espasticidad o rigidez'**
  String get sintEspasticidad;

  /// No description provided for @sintDebilidad.
  ///
  /// In es, this message translates to:
  /// **'Debilidad muscular'**
  String get sintDebilidad;

  /// No description provided for @sintTemblor.
  ///
  /// In es, this message translates to:
  /// **'Temblor'**
  String get sintTemblor;

  /// No description provided for @sintCoordinacion.
  ///
  /// In es, this message translates to:
  /// **'Falta de coordinación (ataxia)'**
  String get sintCoordinacion;

  /// No description provided for @sintEquilibrio.
  ///
  /// In es, this message translates to:
  /// **'Problemas de equilibrio'**
  String get sintEquilibrio;

  /// No description provided for @sintVertigo.
  ///
  /// In es, this message translates to:
  /// **'Vértigo o mareo'**
  String get sintVertigo;

  /// No description provided for @sintDolor.
  ///
  /// In es, this message translates to:
  /// **'Dolor neuropático'**
  String get sintDolor;

  /// No description provided for @sintAbrazo.
  ///
  /// In es, this message translates to:
  /// **'Abrazo de la EM (opresión en el tronco)'**
  String get sintAbrazo;

  /// No description provided for @sintVisionBorrosa.
  ///
  /// In es, this message translates to:
  /// **'Visión borrosa'**
  String get sintVisionBorrosa;

  /// No description provided for @sintVisionDoble.
  ///
  /// In es, this message translates to:
  /// **'Visión doble'**
  String get sintVisionDoble;

  /// No description provided for @sintNeuritis.
  ///
  /// In es, this message translates to:
  /// **'Dolor o pérdida de visión en un ojo'**
  String get sintNeuritis;

  /// No description provided for @sintNiebla.
  ///
  /// In es, this message translates to:
  /// **'Niebla mental (concentración o memoria)'**
  String get sintNiebla;

  /// No description provided for @sintHabla.
  ///
  /// In es, this message translates to:
  /// **'Dificultad al hablar'**
  String get sintHabla;

  /// No description provided for @sintTragar.
  ///
  /// In es, this message translates to:
  /// **'Dificultad al tragar'**
  String get sintTragar;

  /// No description provided for @sintVejiga.
  ///
  /// In es, this message translates to:
  /// **'Problemas de vejiga (urgencia o frecuencia)'**
  String get sintVejiga;

  /// No description provided for @sintIntestino.
  ///
  /// In es, this message translates to:
  /// **'Estreñimiento o problemas intestinales'**
  String get sintIntestino;

  /// No description provided for @sintSexual.
  ///
  /// In es, this message translates to:
  /// **'Problemas de intimidad o sexuales'**
  String get sintSexual;

  /// No description provided for @sintSueno.
  ///
  /// In es, this message translates to:
  /// **'Mala calidad del sueño'**
  String get sintSueno;

  /// No description provided for @sintCalor.
  ///
  /// In es, this message translates to:
  /// **'Sensibilidad al calor'**
  String get sintCalor;

  /// No description provided for @broteTitulo.
  ///
  /// In es, this message translates to:
  /// **'Registrar un brote'**
  String get broteTitulo;

  /// No description provided for @broteDesencadenante.
  ///
  /// In es, this message translates to:
  /// **'¿Hay fiebre, infección o calor/ejercicio?'**
  String get broteDesencadenante;

  /// No description provided for @broteDesencadenanteSub.
  ///
  /// In es, this message translates to:
  /// **'Desencadenantes de pseudobrote'**
  String get broteDesencadenanteSub;

  /// No description provided for @broteMayor24h.
  ///
  /// In es, this message translates to:
  /// **'¿Dura más de 24 horas?'**
  String get broteMayor24h;

  /// No description provided for @broteSintomaNuevo.
  ///
  /// In es, this message translates to:
  /// **'¿Es un síntoma nuevo o que empeora?'**
  String get broteSintomaNuevo;

  /// No description provided for @broteNotaLabel.
  ///
  /// In es, this message translates to:
  /// **'Nota (opcional)'**
  String get broteNotaLabel;

  /// No description provided for @broteNotaHint.
  ///
  /// In es, this message translates to:
  /// **'Qué síntoma, desde cuándo…'**
  String get broteNotaHint;

  /// No description provided for @broteGuardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar brote'**
  String get broteGuardar;

  /// No description provided for @broteCatBrote.
  ///
  /// In es, this message translates to:
  /// **'Posible brote'**
  String get broteCatBrote;

  /// No description provided for @broteCatPseudobrote.
  ///
  /// In es, this message translates to:
  /// **'Posible pseudobrote'**
  String get broteCatPseudobrote;

  /// No description provided for @broteCatVigilar.
  ///
  /// In es, this message translates to:
  /// **'En observación'**
  String get broteCatVigilar;

  /// No description provided for @broteTituloBrote.
  ///
  /// In es, this message translates to:
  /// **'Encaja con un brote'**
  String get broteTituloBrote;

  /// No description provided for @broteTituloPseudobrote.
  ///
  /// In es, this message translates to:
  /// **'Podría ser un pseudobrote'**
  String get broteTituloPseudobrote;

  /// No description provided for @broteTituloVigilar.
  ///
  /// In es, this message translates to:
  /// **'Aún es pronto para saberlo'**
  String get broteTituloVigilar;

  /// No description provided for @broteConsejoBrote.
  ///
  /// In es, this message translates to:
  /// **'Un síntoma nuevo o que empeora, de más de 24 horas y sin un desencadenante claro (fiebre, infección, calor…), encaja con el patrón de un brote. Contacta pronto con tu neurólogo o la enfermería de EM.'**
  String get broteConsejoBrote;

  /// No description provided for @broteConsejoPseudobrote.
  ///
  /// In es, this message translates to:
  /// **'Un desencadenante como la fiebre, una infección (muy a menudo de orina), el calor o el ejercicio (fenómeno de Uhthoff) puede empeorar tus síntomas sin que haya daño nuevo. Corrige la causa: trata la infección, refréscate, hidrátate y descansa. Importante: tener un desencadenante no descarta un brote real; si el síntoma es intenso, nuevo o no mejora al corregir la causa, llama a tu equipo de EM.'**
  String get broteConsejoPseudobrote;

  /// No description provided for @broteConsejoVigilar.
  ///
  /// In es, this message translates to:
  /// **'Anota cómo evoluciona. Si un síntoma nuevo o que empeora dura más de 24 horas sin un desencadenante claro, trátalo como un posible brote y llama a tu neurólogo. Si aparece de forma muy brusca o es grave, no esperes.'**
  String get broteConsejoVigilar;

  /// No description provided for @broteAviso.
  ///
  /// In es, this message translates to:
  /// **'Esto es orientación, no un diagnóstico. Ante señales graves o de aparición muy brusca (pérdida de visión, debilidad intensa, dificultad para hablar, tragar o caminar, problemas de equilibrio), busca atención médica urgente.'**
  String get broteAviso;

  /// No description provided for @pddsTitulo.
  ///
  /// In es, this message translates to:
  /// **'Discapacidad (PDDS)'**
  String get pddsTitulo;

  /// No description provided for @pddsEvolucion.
  ///
  /// In es, this message translates to:
  /// **'Evolución (0–8)'**
  String get pddsEvolucion;

  /// No description provided for @pddsEvolucionPie.
  ///
  /// In es, this message translates to:
  /// **'A mayor número, mayor discapacidad. De la más antigua (izquierda) a la más reciente.'**
  String get pddsEvolucionPie;

  /// No description provided for @pddsFabLabel.
  ///
  /// In es, this message translates to:
  /// **'Registrar nivel'**
  String get pddsFabLabel;

  /// No description provided for @pddsTarjetaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Nivel de discapacidad (PDDS)'**
  String get pddsTarjetaTitulo;

  /// No description provided for @pddsVacio.
  ///
  /// In es, this message translates to:
  /// **'Una autoevaluación de tu discapacidad en 9 niveles, del 0 (normal) al 8 (encamado). Útil para enseñar su evolución al neurólogo; no sustituye su valoración.'**
  String get pddsVacio;

  /// No description provided for @pddsUltimoPie.
  ///
  /// In es, this message translates to:
  /// **'Último, el {fecha}. A mayor número, mayor discapacidad.'**
  String pddsUltimoPie(String fecha);

  /// No description provided for @pddsSelectorTitulo.
  ///
  /// In es, this message translates to:
  /// **'Nivel PDDS'**
  String get pddsSelectorTitulo;

  /// No description provided for @pddsPregunta.
  ///
  /// In es, this message translates to:
  /// **'¿Cuál describe mejor tu situación hoy?'**
  String get pddsPregunta;

  /// No description provided for @pddsNivel0.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get pddsNivel0;

  /// No description provided for @pddsNivel1.
  ///
  /// In es, this message translates to:
  /// **'Discapacidad leve'**
  String get pddsNivel1;

  /// No description provided for @pddsNivel2.
  ///
  /// In es, this message translates to:
  /// **'Discapacidad moderada'**
  String get pddsNivel2;

  /// No description provided for @pddsNivel3.
  ///
  /// In es, this message translates to:
  /// **'Dificultad para caminar'**
  String get pddsNivel3;

  /// No description provided for @pddsNivel4.
  ///
  /// In es, this message translates to:
  /// **'Bastón ocasional'**
  String get pddsNivel4;

  /// No description provided for @pddsNivel5.
  ///
  /// In es, this message translates to:
  /// **'Bastón constante'**
  String get pddsNivel5;

  /// No description provided for @pddsNivel6.
  ///
  /// In es, this message translates to:
  /// **'Apoyo en ambos lados'**
  String get pddsNivel6;

  /// No description provided for @pddsNivel7.
  ///
  /// In es, this message translates to:
  /// **'Silla de ruedas'**
  String get pddsNivel7;

  /// No description provided for @pddsNivel8.
  ///
  /// In es, this message translates to:
  /// **'Encamado'**
  String get pddsNivel8;

  /// No description provided for @pddsDesc0.
  ///
  /// In es, this message translates to:
  /// **'Sin síntomas o solo molestias leves (por ejemplo, sensitivas) que no me limitan la actividad.'**
  String get pddsDesc0;

  /// No description provided for @pddsDesc1.
  ///
  /// In es, this message translates to:
  /// **'Tengo algunos síntomas de la EM, pero no me limitan la actividad.'**
  String get pddsDesc1;

  /// No description provided for @pddsDesc2.
  ///
  /// In es, this message translates to:
  /// **'Los síntomas me limitan algunas actividades, pero camino sin problema.'**
  String get pddsDesc2;

  /// No description provided for @pddsDesc3.
  ///
  /// In es, this message translates to:
  /// **'La EM me dificulta caminar, pero todavía no necesito bastón ni apoyo.'**
  String get pddsDesc3;

  /// No description provided for @pddsDesc4.
  ///
  /// In es, this message translates to:
  /// **'Uso bastón o apoyo para caminar, sobre todo fuera de casa o en distancias largas.'**
  String get pddsDesc4;

  /// No description provided for @pddsDesc5.
  ///
  /// In es, this message translates to:
  /// **'Necesito bastón o apoyo para casi todo, también en distancias cortas.'**
  String get pddsDesc5;

  /// No description provided for @pddsDesc6.
  ///
  /// In es, this message translates to:
  /// **'Necesito apoyo a ambos lados (dos bastones, muletas o andador) para caminar.'**
  String get pddsDesc6;

  /// No description provided for @pddsDesc7.
  ///
  /// In es, this message translates to:
  /// **'Me desplazo sobre todo en silla de ruedas o scooter; solo doy unos pasos.'**
  String get pddsDesc7;

  /// No description provided for @pddsDesc8.
  ///
  /// In es, this message translates to:
  /// **'Paso la mayor parte del día en cama.'**
  String get pddsDesc8;

  /// No description provided for @fatigaMfisTitulo.
  ///
  /// In es, this message translates to:
  /// **'Fatiga (MFIS-5)'**
  String get fatigaMfisTitulo;

  /// No description provided for @mfisEvolucion.
  ///
  /// In es, this message translates to:
  /// **'Evolución (0–20)'**
  String get mfisEvolucion;

  /// No description provided for @mfisEvolucionPie.
  ///
  /// In es, this message translates to:
  /// **'A mayor número, mayor impacto de la fatiga. De la más antigua (izquierda) a la más reciente.'**
  String get mfisEvolucionPie;

  /// No description provided for @mfisFabLabel.
  ///
  /// In es, this message translates to:
  /// **'Hacer cuestionario'**
  String get mfisFabLabel;

  /// No description provided for @mfisTarjetaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Impacto de la fatiga (MFIS-5)'**
  String get mfisTarjetaTitulo;

  /// No description provided for @mfisVacio.
  ///
  /// In es, this message translates to:
  /// **'Un cuestionario de 5 preguntas sobre cómo te ha afectado la fatiga en las últimas 4 semanas. Útil para enseñar su evolución al neurólogo.'**
  String get mfisVacio;

  /// No description provided for @mfisUltimoPie.
  ///
  /// In es, this message translates to:
  /// **'Último, el {fecha}. A mayor número, mayor impacto.'**
  String mfisUltimoPie(String fecha);

  /// No description provided for @mfisEnunciado.
  ///
  /// In es, this message translates to:
  /// **'Por tu fatiga durante las últimas 4 semanas, ¿con qué frecuencia…'**
  String get mfisEnunciado;

  /// No description provided for @mfisEscala.
  ///
  /// In es, this message translates to:
  /// **'0 = Nunca · 4 = Casi siempre'**
  String get mfisEscala;

  /// No description provided for @mfisTotal.
  ///
  /// In es, this message translates to:
  /// **'Total: {total}/20'**
  String mfisTotal(int total);

  /// No description provided for @mfisItem0.
  ///
  /// In es, this message translates to:
  /// **'has estado menos alerta?'**
  String get mfisItem0;

  /// No description provided for @mfisItem1.
  ///
  /// In es, this message translates to:
  /// **'has tenido limitada tu capacidad de hacer cosas fuera de casa?'**
  String get mfisItem1;

  /// No description provided for @mfisItem2.
  ///
  /// In es, this message translates to:
  /// **'te ha costado mantener el esfuerzo físico durante periodos largos?'**
  String get mfisItem2;

  /// No description provided for @mfisItem3.
  ///
  /// In es, this message translates to:
  /// **'has sido menos capaz de completar tareas que requieren esfuerzo físico?'**
  String get mfisItem3;

  /// No description provided for @mfisItem4.
  ///
  /// In es, this message translates to:
  /// **'te ha costado concentrarte?'**
  String get mfisItem4;

  /// No description provided for @mfisResp0.
  ///
  /// In es, this message translates to:
  /// **'Nunca'**
  String get mfisResp0;

  /// No description provided for @mfisResp1.
  ///
  /// In es, this message translates to:
  /// **'Pocas veces'**
  String get mfisResp1;

  /// No description provided for @mfisResp2.
  ///
  /// In es, this message translates to:
  /// **'A veces'**
  String get mfisResp2;

  /// No description provided for @mfisResp3.
  ///
  /// In es, this message translates to:
  /// **'A menudo'**
  String get mfisResp3;

  /// No description provided for @mfisResp4.
  ///
  /// In es, this message translates to:
  /// **'Casi siempre'**
  String get mfisResp4;

  /// No description provided for @notaOpcional.
  ///
  /// In es, this message translates to:
  /// **'Nota (opcional)'**
  String get notaOpcional;

  /// No description provided for @eliminar.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get eliminar;

  /// No description provided for @campoFecha.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get campoFecha;

  /// No description provided for @caidasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Caídas'**
  String get caidasTitulo;

  /// No description provided for @caidasVacio.
  ///
  /// In es, this message translates to:
  /// **'Aún no has registrado ninguna caída. Toca «Registrar caída» cuando ocurra; llevar la cuenta ayuda a tu neurólogo a valorar el riesgo.'**
  String get caidasVacio;

  /// No description provided for @caidasFab.
  ///
  /// In es, this message translates to:
  /// **'Registrar caída'**
  String get caidasFab;

  /// No description provided for @caidasResumenTitulo.
  ///
  /// In es, this message translates to:
  /// **'Caídas registradas'**
  String get caidasResumenTitulo;

  /// No description provided for @caidasResumenPie.
  ///
  /// In es, this message translates to:
  /// **'en los últimos 90 días ({total} en total).'**
  String caidasResumenPie(int total);

  /// No description provided for @caidasLesion.
  ///
  /// In es, this message translates to:
  /// **'Lesión'**
  String get caidasLesion;

  /// No description provided for @caidasEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar caída'**
  String get caidasEditar;

  /// No description provided for @caidasNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva caída'**
  String get caidasNueva;

  /// No description provided for @caidasQuePaso.
  ///
  /// In es, this message translates to:
  /// **'¿Qué pasó?'**
  String get caidasQuePaso;

  /// No description provided for @caidasSinEspecificar.
  ///
  /// In es, this message translates to:
  /// **'Sin especificar'**
  String get caidasSinEspecificar;

  /// No description provided for @caidasHuboLesion.
  ///
  /// In es, this message translates to:
  /// **'¿Hubo lesión?'**
  String get caidasHuboLesion;

  /// No description provided for @caidasHuboLesionSub.
  ///
  /// In es, this message translates to:
  /// **'Golpe, herida, fractura…'**
  String get caidasHuboLesionSub;

  /// No description provided for @caidasNotaHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. en la ducha, al levantarme de la cama'**
  String get caidasNotaHint;

  /// No description provided for @caidaEquilibrio.
  ///
  /// In es, this message translates to:
  /// **'Pérdida de equilibrio'**
  String get caidaEquilibrio;

  /// No description provided for @caidaPierna.
  ///
  /// In es, this message translates to:
  /// **'Fallo o debilidad en una pierna'**
  String get caidaPierna;

  /// No description provided for @caidaTropiezo.
  ///
  /// In es, this message translates to:
  /// **'Tropiezo con un obstáculo'**
  String get caidaTropiezo;

  /// No description provided for @caidaMareo.
  ///
  /// In es, this message translates to:
  /// **'Mareo o vértigo'**
  String get caidaMareo;

  /// No description provided for @caidaFatiga.
  ///
  /// In es, this message translates to:
  /// **'Cansancio o debilidad'**
  String get caidaFatiga;

  /// No description provided for @caidaOtro.
  ///
  /// In es, this message translates to:
  /// **'Otra causa'**
  String get caidaOtro;

  /// No description provided for @vbTitulo.
  ///
  /// In es, this message translates to:
  /// **'Vejiga e intestino'**
  String get vbTitulo;

  /// No description provided for @vbVejiga.
  ///
  /// In es, this message translates to:
  /// **'Vejiga'**
  String get vbVejiga;

  /// No description provided for @vbIntestino.
  ///
  /// In es, this message translates to:
  /// **'Intestino'**
  String get vbIntestino;

  /// No description provided for @vbAyuda.
  ///
  /// In es, this message translates to:
  /// **'Marca cómo te han ido hoy. Lo verá tu equipo de EM en el informe si lo incluyes.'**
  String get vbAyuda;

  /// No description provided for @vbNotaHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. urgencia, escapes, estreñimiento'**
  String get vbNotaHint;

  /// No description provided for @vbEscala0.
  ///
  /// In es, this message translates to:
  /// **'Sin molestias'**
  String get vbEscala0;

  /// No description provided for @vbEscala1.
  ///
  /// In es, this message translates to:
  /// **'Leve'**
  String get vbEscala1;

  /// No description provided for @vbEscala2.
  ///
  /// In es, this message translates to:
  /// **'Moderado'**
  String get vbEscala2;

  /// No description provided for @vbEscala3.
  ///
  /// In es, this message translates to:
  /// **'Marcado'**
  String get vbEscala3;

  /// No description provided for @accionLlamar.
  ///
  /// In es, this message translates to:
  /// **'Llamar'**
  String get accionLlamar;

  /// No description provided for @editar.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get editar;

  /// No description provided for @anadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get anadir;

  /// No description provided for @errAbrirMarcador.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el marcador.'**
  String get errAbrirMarcador;

  /// No description provided for @errAbrirEnlace.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir el enlace.'**
  String get errAbrirEnlace;

  /// No description provided for @equipoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Equipo de atención'**
  String get equipoTitulo;

  /// No description provided for @equipoVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tu equipo, a mano'**
  String get equipoVacioTitulo;

  /// No description provided for @equipoVacioCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Pulsa «Añadir» para tener a mano a tu neurólogo, la enfermería de EM o el hospital, con botón de llamar.'**
  String get equipoVacioCuerpo;

  /// No description provided for @equipoEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar contacto'**
  String get equipoEditar;

  /// No description provided for @equipoNuevo.
  ///
  /// In es, this message translates to:
  /// **'Nuevo contacto'**
  String get equipoNuevo;

  /// No description provided for @equipoNombreVacio.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del contacto'**
  String get equipoNombreVacio;

  /// No description provided for @equipoNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get equipoNombre;

  /// No description provided for @equipoRol.
  ///
  /// In es, this message translates to:
  /// **'Rol (opcional)'**
  String get equipoRol;

  /// No description provided for @equipoRolHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. Neuróloga · Enfermería de EM'**
  String get equipoRolHint;

  /// No description provided for @equipoTelefono.
  ///
  /// In es, this message translates to:
  /// **'Teléfono (opcional)'**
  String get equipoTelefono;

  /// No description provided for @equipoNotaHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. hospital, horario, nº de historia'**
  String get equipoNotaHint;

  /// No description provided for @asocTitulo.
  ///
  /// In es, this message translates to:
  /// **'Asociaciones'**
  String get asocTitulo;

  /// No description provided for @asocBuscar.
  ///
  /// In es, this message translates to:
  /// **'Buscar por nombre o lugar'**
  String get asocBuscar;

  /// No description provided for @asocIntro.
  ///
  /// In es, this message translates to:
  /// **'Asociaciones de esclerosis múltiple en España. Dan apoyo, rehabilitación e información. Fuente: Esclerosis Múltiple España.'**
  String get asocIntro;

  /// No description provided for @asocWeb.
  ///
  /// In es, this message translates to:
  /// **'Web'**
  String get asocWeb;

  /// No description provided for @asocVacio.
  ///
  /// In es, this message translates to:
  /// **'Ninguna asociación coincide con «{busqueda}».'**
  String asocVacio(String busqueda);

  /// No description provided for @diarioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Diario'**
  String get diarioTitulo;

  /// No description provided for @diarioEscribirHoy.
  ///
  /// In es, this message translates to:
  /// **'Escribir hoy'**
  String get diarioEscribirHoy;

  /// No description provided for @diarioEditarHoy.
  ///
  /// In es, this message translates to:
  /// **'Editar hoy'**
  String get diarioEditarHoy;

  /// No description provided for @diarioVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tu diario, a tu aire'**
  String get diarioVacioTitulo;

  /// No description provided for @diarioVacioCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Escribe cómo ha ido el día con tus palabras: lo que notaste, cómo te sentó la medicación o cualquier cosa que no cabe en el check-in. Es solo para ti.'**
  String get diarioVacioCuerpo;

  /// No description provided for @diarioHint.
  ///
  /// In es, this message translates to:
  /// **'Escribe cómo ha ido el día…'**
  String get diarioHint;

  /// No description provided for @pregTitulo.
  ///
  /// In es, this message translates to:
  /// **'Preguntas para la consulta'**
  String get pregTitulo;

  /// No description provided for @pregPendientes.
  ///
  /// In es, this message translates to:
  /// **'Pendientes · {n}'**
  String pregPendientes(int n);

  /// No description provided for @pregResueltas.
  ///
  /// In es, this message translates to:
  /// **'Resueltas'**
  String get pregResueltas;

  /// No description provided for @pregMarcarPendiente.
  ///
  /// In es, this message translates to:
  /// **'Marcar como pendiente'**
  String get pregMarcarPendiente;

  /// No description provided for @pregMarcarResuelta.
  ///
  /// In es, this message translates to:
  /// **'Marcar como resuelta'**
  String get pregMarcarResuelta;

  /// No description provided for @pregVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Lo que quieras preguntar'**
  String get pregVacioTitulo;

  /// No description provided for @pregVacioCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Apunta aquí las dudas que te surjan entre visitas y márcalas como resueltas cuando te las respondan. Así no llegas a la consulta sin ellas.'**
  String get pregVacioCuerpo;

  /// No description provided for @pregEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar pregunta'**
  String get pregEditar;

  /// No description provided for @pregNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva pregunta'**
  String get pregNueva;

  /// No description provided for @pregVacia.
  ///
  /// In es, this message translates to:
  /// **'Escribe la pregunta'**
  String get pregVacia;

  /// No description provided for @pregLabel.
  ///
  /// In es, this message translates to:
  /// **'Pregunta'**
  String get pregLabel;

  /// No description provided for @pregHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. ¿El cansancio de las tardes es normal?'**
  String get pregHint;

  /// No description provided for @campoNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get campoNombre;

  /// No description provided for @medTitulo.
  ///
  /// In es, this message translates to:
  /// **'Medicación'**
  String get medTitulo;

  /// No description provided for @medVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Sin medicamentos todavía'**
  String get medVacioTitulo;

  /// No description provided for @medVacioCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Pulsa «Añadir» para registrar tu TME, esteroides o sintomáticos y llevar la adherencia.'**
  String get medVacioCuerpo;

  /// No description provided for @medEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar medicamento'**
  String get medEditar;

  /// No description provided for @medNuevo.
  ///
  /// In es, this message translates to:
  /// **'Nuevo medicamento'**
  String get medNuevo;

  /// No description provided for @medNombreVacio.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del medicamento'**
  String get medNombreVacio;

  /// No description provided for @medTipo.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get medTipo;

  /// No description provided for @medDosis.
  ///
  /// In es, this message translates to:
  /// **'Dosis (opcional)'**
  String get medDosis;

  /// No description provided for @medDosisHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. 20 mg'**
  String get medDosisHint;

  /// No description provided for @medPauta.
  ///
  /// In es, this message translates to:
  /// **'Pauta (opcional)'**
  String get medPauta;

  /// No description provided for @medPautaHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. 1 al día · inyección semanal'**
  String get medPautaHint;

  /// No description provided for @medTipoTme.
  ///
  /// In es, this message translates to:
  /// **'TME'**
  String get medTipoTme;

  /// No description provided for @medTipoEsteroide.
  ///
  /// In es, this message translates to:
  /// **'Esteroide'**
  String get medTipoEsteroide;

  /// No description provided for @medTipoSintomatico.
  ///
  /// In es, this message translates to:
  /// **'Sintomático'**
  String get medTipoSintomatico;

  /// No description provided for @citasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Citas médicas'**
  String get citasTitulo;

  /// No description provided for @citasSinCalendario.
  ///
  /// In es, this message translates to:
  /// **'No se encontró una app de calendario.'**
  String get citasSinCalendario;

  /// No description provided for @citasProximas.
  ///
  /// In es, this message translates to:
  /// **'Próximas'**
  String get citasProximas;

  /// No description provided for @citasPasadas.
  ///
  /// In es, this message translates to:
  /// **'Pasadas'**
  String get citasPasadas;

  /// No description provided for @citasAlCalendario.
  ///
  /// In es, this message translates to:
  /// **'Añadir al calendario'**
  String get citasAlCalendario;

  /// No description provided for @citasVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tus próximas citas'**
  String get citasVacioTitulo;

  /// No description provided for @citasVacioCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Pulsa «Añadir» para apuntar una visita y recibir un aviso el día antes. Luego puedes añadirla a tu calendario con un toque.'**
  String get citasVacioCuerpo;

  /// No description provided for @citasEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar cita'**
  String get citasEditar;

  /// No description provided for @citasNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva cita'**
  String get citasNueva;

  /// No description provided for @citasTituloVacio.
  ///
  /// In es, this message translates to:
  /// **'Escribe para qué es la cita'**
  String get citasTituloVacio;

  /// No description provided for @citasPara.
  ///
  /// In es, this message translates to:
  /// **'Para qué'**
  String get citasPara;

  /// No description provided for @citasParaHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. Neurología · Resonancia · Rehabilitación'**
  String get citasParaHint;

  /// No description provided for @citasLugar.
  ///
  /// In es, this message translates to:
  /// **'Lugar (opcional)'**
  String get citasLugar;

  /// No description provided for @citasLugarHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. Hospital · consulta 3'**
  String get citasLugarHint;

  /// No description provided for @citasNotaHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. llevar informes, ir en ayunas'**
  String get citasNotaHint;

  /// No description provided for @citasAvisoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Cita: {titulo}'**
  String citasAvisoTitulo(String titulo);

  /// No description provided for @suenoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Sueño'**
  String get suenoTitulo;

  /// No description provided for @suenoAMano.
  ///
  /// In es, this message translates to:
  /// **'A mano'**
  String get suenoAMano;

  /// No description provided for @suenoEstaNoche.
  ///
  /// In es, this message translates to:
  /// **'Esta noche'**
  String get suenoEstaNoche;

  /// No description provided for @suenoMeAcoste.
  ///
  /// In es, this message translates to:
  /// **'Me acosté'**
  String get suenoMeAcoste;

  /// No description provided for @suenoMeLevante.
  ///
  /// In es, this message translates to:
  /// **'Me levanté'**
  String get suenoMeLevante;

  /// No description provided for @suenoHasDormido.
  ///
  /// In es, this message translates to:
  /// **'Has dormido {dur}'**
  String suenoHasDormido(String dur);

  /// No description provided for @suenoVoyDormir.
  ///
  /// In es, this message translates to:
  /// **'Me voy a dormir'**
  String get suenoVoyDormir;

  /// No description provided for @suenoMeLevanto.
  ///
  /// In es, this message translates to:
  /// **'Me levanto'**
  String get suenoMeLevanto;

  /// No description provided for @suenoDespertares.
  ///
  /// In es, this message translates to:
  /// **'Despertares'**
  String get suenoDespertares;

  /// No description provided for @suenoUnoMenos.
  ///
  /// In es, this message translates to:
  /// **'Uno menos'**
  String get suenoUnoMenos;

  /// No description provided for @suenoUnoMas.
  ///
  /// In es, this message translates to:
  /// **'Uno más'**
  String get suenoUnoMas;

  /// No description provided for @suenoEditarHoras.
  ///
  /// In es, this message translates to:
  /// **'Editar las horas a mano'**
  String get suenoEditarHoras;

  /// No description provided for @suenoHorasDormidas.
  ///
  /// In es, this message translates to:
  /// **'Horas dormidas'**
  String get suenoHorasDormidas;

  /// No description provided for @suenoNNoches.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 noche} other{{n} noches}}'**
  String suenoNNoches(int n);

  /// No description provided for @suenoMediaPie.
  ///
  /// In es, this message translates to:
  /// **'Media {dur} · de la noche más antigua (izquierda) a hoy (derecha)'**
  String suenoMediaPie(String dur);

  /// No description provided for @suenoAcosteALas.
  ///
  /// In es, this message translates to:
  /// **'Me acosté a las {hora}'**
  String suenoAcosteALas(String hora);

  /// No description provided for @suenoSinHoras.
  ///
  /// In es, this message translates to:
  /// **'Sin horas'**
  String get suenoSinHoras;

  /// No description provided for @suenoNDespertares.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 despertar} other{{n} despertares}}'**
  String suenoNDespertares(int n);

  /// No description provided for @suenoEditorTitulo.
  ///
  /// In es, this message translates to:
  /// **'Horas de sueño'**
  String get suenoEditorTitulo;

  /// No description provided for @suenoNocheDel.
  ///
  /// In es, this message translates to:
  /// **'Noche del'**
  String get suenoNocheDel;

  /// No description provided for @suenoDiaSiguiente.
  ///
  /// In es, this message translates to:
  /// **'del día siguiente'**
  String get suenoDiaSiguiente;

  /// No description provided for @suenoDormirias.
  ///
  /// In es, this message translates to:
  /// **'Dormirías {dur}'**
  String suenoDormirias(String dur);

  /// No description provided for @calBueno.
  ///
  /// In es, this message translates to:
  /// **'Buen descanso'**
  String get calBueno;

  /// No description provided for @calAceptable.
  ///
  /// In es, this message translates to:
  /// **'Descanso aceptable'**
  String get calAceptable;

  /// No description provided for @calJusto.
  ///
  /// In es, this message translates to:
  /// **'Descanso justo'**
  String get calJusto;

  /// No description provided for @calMalo.
  ///
  /// In es, this message translates to:
  /// **'Mal descanso'**
  String get calMalo;

  /// No description provided for @aMano.
  ///
  /// In es, this message translates to:
  /// **'A mano'**
  String get aMano;

  /// No description provided for @inyTitulo.
  ///
  /// In es, this message translates to:
  /// **'Inyección'**
  String get inyTitulo;

  /// No description provided for @inyRegistrada.
  ///
  /// In es, this message translates to:
  /// **'Inyección registrada en {sitio}'**
  String inyRegistrada(String sitio);

  /// No description provided for @inyZonas.
  ///
  /// In es, this message translates to:
  /// **'Zonas'**
  String get inyZonas;

  /// No description provided for @inySugerida.
  ///
  /// In es, this message translates to:
  /// **'Siguiente zona sugerida'**
  String get inySugerida;

  /// No description provided for @inySugeridaPie.
  ///
  /// In es, this message translates to:
  /// **'La que llevas más tiempo sin usar.'**
  String get inySugeridaPie;

  /// No description provided for @inyRegistrarHoy.
  ///
  /// In es, this message translates to:
  /// **'Registrar hoy aquí'**
  String get inyRegistrarHoy;

  /// No description provided for @inyUltimaVez.
  ///
  /// In es, this message translates to:
  /// **'Última vez: {x}'**
  String inyUltimaVez(String x);

  /// No description provided for @inyRegistrar.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get inyRegistrar;

  /// No description provided for @inyEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar inyección'**
  String get inyEditar;

  /// No description provided for @inyNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva inyección'**
  String get inyNueva;

  /// No description provided for @inyZona.
  ///
  /// In es, this message translates to:
  /// **'Zona'**
  String get inyZona;

  /// No description provided for @inyNotaHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. molestias, enrojecimiento'**
  String get inyNotaHint;

  /// No description provided for @inyNunca.
  ///
  /// In es, this message translates to:
  /// **'nunca'**
  String get inyNunca;

  /// No description provided for @inyHoy.
  ///
  /// In es, this message translates to:
  /// **'hoy'**
  String get inyHoy;

  /// No description provided for @inyAyer.
  ///
  /// In es, this message translates to:
  /// **'ayer'**
  String get inyAyer;

  /// No description provided for @inyHaceDias.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{hace 1 día} other{hace {n} días}}'**
  String inyHaceDias(int n);

  /// No description provided for @inyMusloIzq.
  ///
  /// In es, this message translates to:
  /// **'Muslo izquierdo'**
  String get inyMusloIzq;

  /// No description provided for @inyMusloDer.
  ///
  /// In es, this message translates to:
  /// **'Muslo derecho'**
  String get inyMusloDer;

  /// No description provided for @inyAbdomenIzq.
  ///
  /// In es, this message translates to:
  /// **'Abdomen izquierdo'**
  String get inyAbdomenIzq;

  /// No description provided for @inyAbdomenDer.
  ///
  /// In es, this message translates to:
  /// **'Abdomen derecho'**
  String get inyAbdomenDer;

  /// No description provided for @inyBrazoIzq.
  ///
  /// In es, this message translates to:
  /// **'Brazo izquierdo'**
  String get inyBrazoIzq;

  /// No description provided for @inyBrazoDer.
  ///
  /// In es, this message translates to:
  /// **'Brazo derecho'**
  String get inyBrazoDer;

  /// No description provided for @inyGluteoIzq.
  ///
  /// In es, this message translates to:
  /// **'Glúteo izquierdo'**
  String get inyGluteoIzq;

  /// No description provided for @inyGluteoDer.
  ///
  /// In es, this message translates to:
  /// **'Glúteo derecho'**
  String get inyGluteoDer;

  /// No description provided for @campoTelefono.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get campoTelefono;

  /// No description provided for @urgTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta de urgencias'**
  String get urgTitulo;

  /// No description provided for @urgPdfError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo generar el PDF.'**
  String get urgPdfError;

  /// No description provided for @urgAyuda.
  ///
  /// In es, this message translates to:
  /// **'Enséñala en urgencias o compártela en PDF para imprimirla. Son los datos que facilitas tú; no sustituyen tu historia clínica.'**
  String get urgAyuda;

  /// No description provided for @urgGenerando.
  ///
  /// In es, this message translates to:
  /// **'Generando…'**
  String get urgGenerando;

  /// No description provided for @urgCompartir.
  ///
  /// In es, this message translates to:
  /// **'Compartir PDF'**
  String get urgCompartir;

  /// No description provided for @urgVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Aún no has rellenado la tarjeta'**
  String get urgVacioTitulo;

  /// No description provided for @urgVacioCuerpo.
  ///
  /// In es, this message translates to:
  /// **'Apunta tu diagnóstico, alergias, grupo sanguíneo, avisos y un contacto. El tratamiento se toma solo de tu medicación.'**
  String get urgVacioCuerpo;

  /// No description provided for @urgRellenar.
  ///
  /// In es, this message translates to:
  /// **'Rellenar'**
  String get urgRellenar;

  /// No description provided for @urgSubcabecera.
  ///
  /// In es, this message translates to:
  /// **'Persona con esclerosis múltiple (EM)'**
  String get urgSubcabecera;

  /// No description provided for @urgAvisos.
  ///
  /// In es, this message translates to:
  /// **'Avisos importantes'**
  String get urgAvisos;

  /// No description provided for @urgDiagnostico.
  ///
  /// In es, this message translates to:
  /// **'Diagnóstico'**
  String get urgDiagnostico;

  /// No description provided for @urgGrupo.
  ///
  /// In es, this message translates to:
  /// **'Grupo sanguíneo'**
  String get urgGrupo;

  /// No description provided for @urgAlergias.
  ///
  /// In es, this message translates to:
  /// **'Alergias'**
  String get urgAlergias;

  /// No description provided for @urgTratamiento.
  ///
  /// In es, this message translates to:
  /// **'Tratamiento actual'**
  String get urgTratamiento;

  /// No description provided for @urgContacto.
  ///
  /// In es, this message translates to:
  /// **'Contacto de urgencia'**
  String get urgContacto;

  /// No description provided for @urgEmDefault.
  ///
  /// In es, this message translates to:
  /// **'Esclerosis múltiple'**
  String get urgEmDefault;

  /// No description provided for @urgDiagLabel.
  ///
  /// In es, this message translates to:
  /// **'Diagnóstico / tipo de EM'**
  String get urgDiagLabel;

  /// No description provided for @urgDiagHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. EM remitente-recurrente'**
  String get urgDiagHint;

  /// No description provided for @urgAlergiasHint.
  ///
  /// In es, this message translates to:
  /// **'medicamentos, látex… o «ninguna conocida»'**
  String get urgAlergiasHint;

  /// No description provided for @urgAvisosHint.
  ///
  /// In es, this message translates to:
  /// **'p. ej. en tratamiento inmunosupresor'**
  String get urgAvisosHint;

  /// No description provided for @urgDelEquipo.
  ///
  /// In es, this message translates to:
  /// **'Del equipo'**
  String get urgDelEquipo;

  /// No description provided for @urgSinContactos.
  ///
  /// In es, this message translates to:
  /// **'No tienes contactos en el equipo.'**
  String get urgSinContactos;

  /// No description provided for @dolorTitulo.
  ///
  /// In es, this message translates to:
  /// **'Mapa del dolor'**
  String get dolorTitulo;

  /// No description provided for @dolorElegirDia.
  ///
  /// In es, this message translates to:
  /// **'Elegir día'**
  String get dolorElegirDia;

  /// No description provided for @dolorDia.
  ///
  /// In es, this message translates to:
  /// **'Día: {fecha}'**
  String dolorDia(String fecha);

  /// No description provided for @dolorDiaHoy.
  ///
  /// In es, this message translates to:
  /// **'Día: {fecha} (hoy)'**
  String dolorDiaHoy(String fecha);

  /// No description provided for @dolorInstruccion.
  ///
  /// In es, this message translates to:
  /// **'Toca una zona para marcar dolor; cada toque sube la intensidad y vuelve a cero. {n, plural, =1{1 zona marcada} other{{n} zonas marcadas}}.'**
  String dolorInstruccion(int n);

  /// No description provided for @dolorFrente.
  ///
  /// In es, this message translates to:
  /// **'Frente'**
  String get dolorFrente;

  /// No description provided for @dolorEspalda.
  ///
  /// In es, this message translates to:
  /// **'Espalda'**
  String get dolorEspalda;

  /// No description provided for @dolorDiasConDolor.
  ///
  /// In es, this message translates to:
  /// **'Días con dolor'**
  String get dolorDiasConDolor;

  /// No description provided for @dolorNZonas.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 zona} other{{n} zonas}}'**
  String dolorNZonas(int n);

  /// No description provided for @escDolor0.
  ///
  /// In es, this message translates to:
  /// **'Sin dolor'**
  String get escDolor0;

  /// No description provided for @escDolor1.
  ///
  /// In es, this message translates to:
  /// **'Leve'**
  String get escDolor1;

  /// No description provided for @escDolor2.
  ///
  /// In es, this message translates to:
  /// **'Moderado'**
  String get escDolor2;

  /// No description provided for @escDolor3.
  ///
  /// In es, this message translates to:
  /// **'Intenso'**
  String get escDolor3;

  /// No description provided for @zdCabeza.
  ///
  /// In es, this message translates to:
  /// **'Cabeza'**
  String get zdCabeza;

  /// No description provided for @zdCuello.
  ///
  /// In es, this message translates to:
  /// **'Cuello'**
  String get zdCuello;

  /// No description provided for @zdHombroIzq.
  ///
  /// In es, this message translates to:
  /// **'Hombro izquierdo'**
  String get zdHombroIzq;

  /// No description provided for @zdHombroDer.
  ///
  /// In es, this message translates to:
  /// **'Hombro derecho'**
  String get zdHombroDer;

  /// No description provided for @zdPecho.
  ///
  /// In es, this message translates to:
  /// **'Pecho'**
  String get zdPecho;

  /// No description provided for @zdBrazoIzq.
  ///
  /// In es, this message translates to:
  /// **'Brazo izquierdo'**
  String get zdBrazoIzq;

  /// No description provided for @zdBrazoDer.
  ///
  /// In es, this message translates to:
  /// **'Brazo derecho'**
  String get zdBrazoDer;

  /// No description provided for @zdAbdomen.
  ///
  /// In es, this message translates to:
  /// **'Abdomen'**
  String get zdAbdomen;

  /// No description provided for @zdManoIzq.
  ///
  /// In es, this message translates to:
  /// **'Mano izquierda'**
  String get zdManoIzq;

  /// No description provided for @zdManoDer.
  ///
  /// In es, this message translates to:
  /// **'Mano derecha'**
  String get zdManoDer;

  /// No description provided for @zdMusloIzq.
  ///
  /// In es, this message translates to:
  /// **'Muslo izquierdo'**
  String get zdMusloIzq;

  /// No description provided for @zdMusloDer.
  ///
  /// In es, this message translates to:
  /// **'Muslo derecho'**
  String get zdMusloDer;

  /// No description provided for @zdRodillaIzq.
  ///
  /// In es, this message translates to:
  /// **'Rodilla izquierda'**
  String get zdRodillaIzq;

  /// No description provided for @zdRodillaDer.
  ///
  /// In es, this message translates to:
  /// **'Rodilla derecha'**
  String get zdRodillaDer;

  /// No description provided for @zdPiernaIzq.
  ///
  /// In es, this message translates to:
  /// **'Pierna izquierda'**
  String get zdPiernaIzq;

  /// No description provided for @zdPiernaDer.
  ///
  /// In es, this message translates to:
  /// **'Pierna derecha'**
  String get zdPiernaDer;

  /// No description provided for @zdPieIzq.
  ///
  /// In es, this message translates to:
  /// **'Pie izquierdo'**
  String get zdPieIzq;

  /// No description provided for @zdPieDer.
  ///
  /// In es, this message translates to:
  /// **'Pie derecho'**
  String get zdPieDer;

  /// No description provided for @zdNuca.
  ///
  /// In es, this message translates to:
  /// **'Nuca'**
  String get zdNuca;

  /// No description provided for @zdEspaldaAlta.
  ///
  /// In es, this message translates to:
  /// **'Espalda alta'**
  String get zdEspaldaAlta;

  /// No description provided for @zdEspaldaMedia.
  ///
  /// In es, this message translates to:
  /// **'Espalda media'**
  String get zdEspaldaMedia;

  /// No description provided for @zdLumbar.
  ///
  /// In es, this message translates to:
  /// **'Zona lumbar'**
  String get zdLumbar;

  /// No description provided for @zdGluteoIzq.
  ///
  /// In es, this message translates to:
  /// **'Glúteo izquierdo'**
  String get zdGluteoIzq;

  /// No description provided for @zdGluteoDer.
  ///
  /// In es, this message translates to:
  /// **'Glúteo derecho'**
  String get zdGluteoDer;

  /// No description provided for @zdGemeloIzq.
  ///
  /// In es, this message translates to:
  /// **'Gemelo izquierdo'**
  String get zdGemeloIzq;

  /// No description provided for @zdGemeloDer.
  ///
  /// In es, this message translates to:
  /// **'Gemelo derecho'**
  String get zdGemeloDer;

  /// No description provided for @pdfSinDatos.
  ///
  /// In es, this message translates to:
  /// **'sin datos'**
  String get pdfSinDatos;

  /// No description provided for @pdfInfDocTitulo.
  ///
  /// In es, this message translates to:
  /// **'Diario EM — Informe para neurología'**
  String get pdfInfDocTitulo;

  /// No description provided for @pdfInfSubject.
  ///
  /// In es, this message translates to:
  /// **'Resumen del periodo {desde} a {hasta}'**
  String pdfInfSubject(Object desde, Object hasta);

  /// No description provided for @pdfInfPie.
  ///
  /// In es, this message translates to:
  /// **'Generado por el titular con Diario EM · Página {pagina} de {total}'**
  String pdfInfPie(Object pagina, Object total);

  /// No description provided for @pdfInfEncTitulo.
  ///
  /// In es, this message translates to:
  /// **'Informe para neurología'**
  String get pdfInfEncTitulo;

  /// No description provided for @pdfInfPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Periodo del {desde} al {hasta} ({n} días)'**
  String pdfInfPeriodo(Object desde, Object hasta, Object n);

  /// No description provided for @pdfInfGenerado.
  ///
  /// In es, this message translates to:
  /// **'Generado el {fecha}'**
  String pdfInfGenerado(Object fecha);

  /// No description provided for @pdfInfSinRegistros.
  ///
  /// In es, this message translates to:
  /// **'Sin registros en el periodo.'**
  String get pdfInfSinRegistros;

  /// No description provided for @pdfInfAviso.
  ///
  /// In es, this message translates to:
  /// **'Estos datos los registra la propia persona para seguir su día a día; no son un diagnóstico ni sustituyen la valoración médica. Sirven para acompañar la consulta con el equipo de EM.'**
  String get pdfInfAviso;

  /// No description provided for @pdfInfResumen.
  ///
  /// In es, this message translates to:
  /// **'Resumen del periodo'**
  String get pdfInfResumen;

  /// No description provided for @pdfInfDiasCheckin.
  ///
  /// In es, this message translates to:
  /// **'Días con check-in: {a} de {b}'**
  String pdfInfDiasCheckin(Object a, Object b);

  /// No description provided for @pdfInfAnimoMedio.
  ///
  /// In es, this message translates to:
  /// **'Ánimo medio: {x}'**
  String pdfInfAnimoMedio(Object x);

  /// No description provided for @pdfInfFatigaMedia.
  ///
  /// In es, this message translates to:
  /// **'Fatiga media: {x}'**
  String pdfInfFatigaMedia(Object x);

  /// No description provided for @pdfInfMedia.
  ///
  /// In es, this message translates to:
  /// **'{v} de {max} ({etq})'**
  String pdfInfMedia(Object etq, Object max, Object v);

  /// No description provided for @pdfInfSintomas.
  ///
  /// In es, this message translates to:
  /// **'Síntomas'**
  String get pdfInfSintomas;

  /// No description provided for @pdfInfColSintoma.
  ///
  /// In es, this message translates to:
  /// **'Síntoma'**
  String get pdfInfColSintoma;

  /// No description provided for @pdfInfColDias.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get pdfInfColDias;

  /// No description provided for @pdfInfColIntensidad.
  ///
  /// In es, this message translates to:
  /// **'Intensidad media (de 3)'**
  String get pdfInfColIntensidad;

  /// No description provided for @pdfInfDolorDias.
  ///
  /// In es, this message translates to:
  /// **'Días con dolor registrado: {n}'**
  String pdfInfDolorDias(Object n);

  /// No description provided for @pdfInfColZona.
  ///
  /// In es, this message translates to:
  /// **'Zona'**
  String get pdfInfColZona;

  /// No description provided for @pdfInfBrotes.
  ///
  /// In es, this message translates to:
  /// **'Posibles brotes registrados'**
  String get pdfInfBrotes;

  /// No description provided for @pdfInfColFecha.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get pdfInfColFecha;

  /// No description provided for @pdfInfColTriaje.
  ///
  /// In es, this message translates to:
  /// **'Triaje'**
  String get pdfInfColTriaje;

  /// No description provided for @pdfInfColDetalles.
  ///
  /// In es, this message translates to:
  /// **'Detalles'**
  String get pdfInfColDetalles;

  /// No description provided for @pdfInfBrDesencadenante.
  ///
  /// In es, this message translates to:
  /// **'con desencadenante (fiebre/calor…)'**
  String get pdfInfBrDesencadenante;

  /// No description provided for @pdfInfBr24h.
  ///
  /// In es, this message translates to:
  /// **'más de 24 h'**
  String get pdfInfBr24h;

  /// No description provided for @pdfInfBrNuevo.
  ///
  /// In es, this message translates to:
  /// **'síntoma nuevo o peor'**
  String get pdfInfBrNuevo;

  /// No description provided for @pdfInfCaidasReg.
  ///
  /// In es, this message translates to:
  /// **'Caídas registradas: {total}'**
  String pdfInfCaidasReg(Object total);

  /// No description provided for @pdfInfCaidasEnDias.
  ///
  /// In es, this message translates to:
  /// **' en {dias, plural, =1{1 día distinto} other{{dias} días distintos}}'**
  String pdfInfCaidasEnDias(int dias);

  /// No description provided for @pdfInfCaidasLesion.
  ///
  /// In es, this message translates to:
  /// **'Con lesión: {n}'**
  String pdfInfCaidasLesion(Object n);

  /// No description provided for @pdfInfAdherencia.
  ///
  /// In es, this message translates to:
  /// **'Medicación y adherencia'**
  String get pdfInfAdherencia;

  /// No description provided for @pdfInfColMed.
  ///
  /// In es, this message translates to:
  /// **'Medicamento'**
  String get pdfInfColMed;

  /// No description provided for @pdfInfColTipo.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get pdfInfColTipo;

  /// No description provided for @pdfInfColDiasToma.
  ///
  /// In es, this message translates to:
  /// **'Días con toma'**
  String get pdfInfColDiasToma;

  /// No description provided for @pdfInfAdhDias.
  ///
  /// In es, this message translates to:
  /// **'{a} de {b}'**
  String pdfInfAdhDias(Object a, Object b);

  /// No description provided for @pdfInfSuenoNoches.
  ///
  /// In es, this message translates to:
  /// **'Noches registradas: {n}'**
  String pdfInfSuenoNoches(Object n);

  /// No description provided for @pdfInfSuenoDuracion.
  ///
  /// In es, this message translates to:
  /// **'Duración media: {x}'**
  String pdfInfSuenoDuracion(Object x);

  /// No description provided for @pdfInfSuenoDespertares.
  ///
  /// In es, this message translates to:
  /// **'Despertares medios por noche: {x}'**
  String pdfInfSuenoDespertares(Object x);

  /// No description provided for @pdfInfSuenoValoracion.
  ///
  /// In es, this message translates to:
  /// **'Valoración media: {etq}'**
  String pdfInfSuenoValoracion(Object etq);

  /// No description provided for @pdfInfFatUltimo.
  ///
  /// In es, this message translates to:
  /// **'Último resultado: {n} de 20'**
  String pdfInfFatUltimo(Object n);

  /// No description provided for @pdfInfFecha.
  ///
  /// In es, this message translates to:
  /// **' ({fecha})'**
  String pdfInfFecha(Object fecha);

  /// No description provided for @pdfInfFatCuestionarios.
  ///
  /// In es, this message translates to:
  /// **'Cuestionarios en el periodo: {n}'**
  String pdfInfFatCuestionarios(Object n);

  /// No description provided for @pdfInfFatNota.
  ///
  /// In es, this message translates to:
  /// **'A mayor puntuación, mayor impacto de la fatiga (0–20).'**
  String get pdfInfFatNota;

  /// No description provided for @pdfInfPddsTitulo.
  ///
  /// In es, this message translates to:
  /// **'Discapacidad (PDDS, autoevaluación)'**
  String get pdfInfPddsTitulo;

  /// No description provided for @pdfInfPddsUltimo.
  ///
  /// In es, this message translates to:
  /// **'Último nivel: {n} de 8 — {etq}'**
  String pdfInfPddsUltimo(Object etq, Object n);

  /// No description provided for @pdfInfPddsRegistros.
  ///
  /// In es, this message translates to:
  /// **'Registros en el periodo: {n}'**
  String pdfInfPddsRegistros(Object n);

  /// No description provided for @pdfInfPddsNota.
  ///
  /// In es, this message translates to:
  /// **'Escala de autoevaluación (0 normal … 8 encamado); orientativa, no sustituye la EDSS de la consulta.'**
  String get pdfInfPddsNota;

  /// No description provided for @pdfInfVbDias.
  ///
  /// In es, this message translates to:
  /// **'Días registrados: {n}'**
  String pdfInfVbDias(Object n);

  /// No description provided for @pdfInfVbSin.
  ///
  /// In es, this message translates to:
  /// **'{nombre}: sin molestias registradas'**
  String pdfInfVbSin(Object nombre);

  /// No description provided for @pdfInfVbCon.
  ///
  /// In es, this message translates to:
  /// **'{nombre}: molestias en {dias, plural, =1{1 día} other{{dias} días}}'**
  String pdfInfVbCon(String nombre, int dias);

  /// No description provided for @pdfInfVbMedia.
  ///
  /// In es, this message translates to:
  /// **', intensidad media {media} de 3'**
  String pdfInfVbMedia(Object media);

  /// No description provided for @pdfUrgDocTitulo.
  ///
  /// In es, this message translates to:
  /// **'Diario EM — Tarjeta de urgencias'**
  String get pdfUrgDocTitulo;

  /// No description provided for @pdfUrgDocSubject.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta de urgencias (esclerosis múltiple)'**
  String get pdfUrgDocSubject;

  /// No description provided for @pdfUrgPie.
  ///
  /// In es, this message translates to:
  /// **'Datos facilitados por la propia persona con Diario EM. No sustituyen la historia clínica; verifíquense con el equipo médico cuando sea posible.'**
  String get pdfUrgPie;

  /// No description provided for @pdfUrgActualizada.
  ///
  /// In es, this message translates to:
  /// **'Actualizada el {fecha}'**
  String pdfUrgActualizada(Object fecha);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'pt',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
