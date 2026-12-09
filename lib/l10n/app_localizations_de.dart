// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get navHoy => 'Heute';

  @override
  String get navHistorial => 'Verlauf';

  @override
  String get navInforme => 'Bericht';

  @override
  String get navMas => 'Mehr';

  @override
  String get ajustesIdioma => 'Sprache';

  @override
  String get ajustesIdiomaAuto => 'Automatisch (System)';

  @override
  String get checkinGuardado => 'Check-in von heute gespeichert';

  @override
  String get hoyComoEstas => 'Wie geht es dir heute?';

  @override
  String get hoyTodoAnotado => 'Für heute alles notiert';

  @override
  String get hoyCheckinTitulo => 'Dein Check-in für heute';

  @override
  String get hoyCheckinSubtitulo =>
      'Stimmung, Fatigue und eine Notiz. Ein Tippen.';

  @override
  String get hoyHacerCheckin => 'Check-in machen';

  @override
  String get hoyEditarCheckin => 'Check-in von heute bearbeiten';

  @override
  String get hoySintomasTitulo => 'Symptome von heute';

  @override
  String get hoyTocaRegistrar => 'Zum Erfassen tippen';

  @override
  String hoySintomasRegistrados(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count erfasst',
      one: '1 erfasst',
    );
    return '$_temp0';
  }

  @override
  String get hoyBroteTitulo => 'Einen Schub erfassen';

  @override
  String get hoyBroteSubtitulo =>
      'Ein neues oder sich verschlechterndes Symptom?';

  @override
  String get hoyRachaEmpieza => 'Starte heute deine Serie';

  @override
  String hoyRacha(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie von $count Tagen',
      one: 'Serie von 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get hoyPatronesTitulo => 'Deine Muster';

  @override
  String hoyPatronesProgreso(int dias, int min) {
    return 'Du hast $dias von $min Tagen mit Check-in. Erfasse weiter, dann siehst du hier mögliche Zusammenhänge (zum Beispiel zwischen Hitze und deiner Fatigue).';
  }

  @override
  String hoyPatronesSinRelaciones(int dias) {
    return 'Mit deinen $dias erfassten Tagen gibt es noch keine klaren Zusammenhänge in deinen Daten.';
  }

  @override
  String hoyPatronesSegun(String fuerza, int n) {
    return '$fuerza Zusammenhang, basierend auf $n Tagen.';
  }

  @override
  String get hoyRelacionFuerte => 'Starker';

  @override
  String get hoyRelacionModerada => 'Moderater';

  @override
  String get hoyPatronesAviso =>
      'Das sind mögliche Zusammenhänge in deinen Daten, keine Ursachen. Besprich sie mit deinem Neurologen.';

  @override
  String get ajustesTitulo => 'Einstellungen';

  @override
  String get ajustesRecordatorio => 'Erinnerung';

  @override
  String get recordatorioDiario => 'Tägliche Medikamenten-Erinnerung';

  @override
  String get recordatorioSub => 'Eine Benachrichtigung pro Tag, auf dem Gerät';

  @override
  String get hora => 'Uhrzeit';

  @override
  String get ajustesAvisoPermiso =>
      'Aktiviere die Benachrichtigungen der App in den Telefoneinstellungen, um die Erinnerung zu nutzen.';

  @override
  String get ajustesApariencia => 'Darstellung';

  @override
  String get ajustesTema => 'Design';

  @override
  String get temaClaro => 'Hell';

  @override
  String get temaAuto => 'Auto';

  @override
  String get temaOscuro => 'Dunkel';

  @override
  String get tamanoTexto => 'Textgröße';

  @override
  String get escalaNormal => 'Normal';

  @override
  String get escalaGrande => 'Groß';

  @override
  String get escalaMuyGrande => 'Sehr groß';

  @override
  String get ajustesTusDatos => 'Deine Daten';

  @override
  String get borrarMisDatos => 'Alle meine Daten löschen';

  @override
  String get noSePuedeDeshacer => 'Kann nicht rückgängig gemacht werden';

  @override
  String get borrarTitulo => 'Alle deine Daten löschen?';

  @override
  String get borrarCuerpo =>
      'Deine Check-ins, Symptome, Schübe, Medikation und Kontakte werden von diesem Gerät gelöscht. Kann nicht rückgängig gemacht werden.';

  @override
  String get cancelar => 'Abbrechen';

  @override
  String get borrarTodo => 'Alles löschen';

  @override
  String get borradoHecho => 'Alle deine Daten wurden gelöscht';

  @override
  String get ajustesCopia => 'Sicherung';

  @override
  String get exportarCopia => 'Sicherung exportieren';

  @override
  String get exportarSub => 'Speichere deine Daten in einer Datei';

  @override
  String get restaurarCopia => 'Sicherung wiederherstellen';

  @override
  String get restaurarSub => 'Ersetze deine Daten durch die einer Datei';

  @override
  String get copiaNota =>
      'Da alles nur auf diesem Telefon gespeichert wird, exportiere ab und zu, um deinen Verlauf beim Telefonwechsel nicht zu verlieren.';

  @override
  String get backupShareSubject => 'Diario-EM-Sicherung';

  @override
  String get backupErrorCrear => 'Die Sicherung konnte nicht erstellt werden.';

  @override
  String get backupErrorLeer => 'Die Datei konnte nicht gelesen werden.';

  @override
  String get restaurarTitulo => 'Diese Sicherung wiederherstellen?';

  @override
  String get restaurarCuerpo =>
      'Deine aktuellen Daten werden durch die der Sicherung ersetzt. Kann nicht rückgängig gemacht werden.';

  @override
  String get restaurarBoton => 'Wiederherstellen';

  @override
  String get backupRestaurada => 'Sicherung wiederhergestellt.';

  @override
  String get backupErrorRestaurar =>
      'Die Sicherung konnte nicht wiederhergestellt werden.';

  @override
  String get avisoNoAbrirEnlace => 'Der Link konnte nicht geöffnet werden.';

  @override
  String get ajustesApoyar => 'Unterstützen';

  @override
  String get apoyarTitulo => 'Unterstütze die Entwicklung';

  @override
  String get apoyarCuerpo =>
      'Diario EM ist kostenlos und bleibt es. Wenn es dir hilft und du möchtest, kannst du einen Kaffee spendieren, um die Entwicklung zu unterstützen. Das ist völlig freiwillig und schaltet nichts frei.';

  @override
  String get apoyarBoton => 'Einen Kaffee spendieren';

  @override
  String get ajustesAcercaDe => 'Über';

  @override
  String acercaVersion(String version) {
    return 'Diario EM · Version $version';
  }

  @override
  String get acercaLocal =>
      'Alles, was du erfasst, wird nur auf diesem Gerät gespeichert: kein Konto, kein Server und nichts wird ins Internet gesendet. Wenn du die App deinstallierst oder ihre Daten löschst, ist alles weg.';

  @override
  String get acercaNoMedico => 'Kein Medizinprodukt.';

  @override
  String get acercaDescripcion =>
      'Diario EM ist ein Tagebuch, um deinen Alltag zu verfolgen und ihn in die Sprechstunde mitzunehmen; es ist keine Diagnose und ersetzt dein Behandlungsteam nicht.';

  @override
  String get acercaPrivacidad => 'Datenschutzerklärung';

  @override
  String get animoMal => 'Schlecht';

  @override
  String get animoRegular => 'Mittel';

  @override
  String get animoBien => 'Gut';

  @override
  String get fatigaNada => 'Keine';

  @override
  String get fatigaPoca => 'Gering';

  @override
  String get fatigaMedia => 'Mittel';

  @override
  String get fatigaMucha => 'Stark';

  @override
  String get calorNada => 'Keine';

  @override
  String get calorAlgo => 'Etwas';

  @override
  String get calorBastante => 'Ziemlich';

  @override
  String get calorMucho => 'Stark';

  @override
  String get etqFatiga => 'Fatigue';

  @override
  String get etqCalor => 'Hitze';

  @override
  String get rango30 => '30 Tage';

  @override
  String get rango90 => '90 Tage';

  @override
  String get rango6meses => '6 Monate';

  @override
  String get rango1ano => '1 Jahr';

  @override
  String get rangoTodo => 'Alles';

  @override
  String get histVacioTitulo => 'Noch nichts anzuzeigen';

  @override
  String get histVacioCuerpo =>
      'Mach ein paar Tage deinen Check-in, dann siehst du hier deinen Verlauf.';

  @override
  String get histTendencias => 'Verläufe';

  @override
  String get histFatigaTitulo => 'Fatigue (0 keine – 3 stark)';

  @override
  String get histAnimoTitulo => 'Stimmung (0 schlecht – 2 gut)';

  @override
  String get histSintomasTitulo => 'Symptome (0 – 3)';

  @override
  String get histDiasRegistrados => 'Erfasste Tage';

  @override
  String get histBrotes => 'Schübe';

  @override
  String histNSintomas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Symptome',
      one: '1 Symptom',
    );
    return '$_temp0';
  }

  @override
  String get informeTitulo => 'Bericht für deinen Neurologen';

  @override
  String get informeEligePeriodo => 'Zeitraum wählen';

  @override
  String get informeQueIncluir => 'Was aufnehmen';

  @override
  String get informeIncluira => 'Der Bericht enthält';

  @override
  String get informeResumenPeriodo => 'Zusammenfassung des Zeitraums';

  @override
  String get tituloSintomas => 'Symptome';

  @override
  String get mapaDolor => 'Schmerzkarte';

  @override
  String get posiblesBrotes => 'Mögliche Schübe';

  @override
  String get caidas => 'Stürze';

  @override
  String get medicacionAdherencia => 'Medikation und Therapietreue';

  @override
  String get sueno => 'Schlaf';

  @override
  String get fatigaMfis5 => 'Fatigue (MFIS-5)';

  @override
  String get discapacidadPdds => 'Behinderung (PDDS)';

  @override
  String get vejigaIntestino => 'Blase und Darm';

  @override
  String get misPreguntas => 'Meine Fragen';

  @override
  String informePreguntasPendientes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offen, am Ende',
      one: '1 offen, am Ende',
    );
    return '$_temp0';
  }

  @override
  String get informeGenerando => 'Wird erstellt…';

  @override
  String get informeGenerar => 'PDF erstellen und teilen';

  @override
  String get informeVacioPeriodo => 'In diesem Zeitraum noch nichts erfasst.';

  @override
  String get informeErrorPdf => 'Das PDF konnte nicht erstellt werden.';

  @override
  String get previoDiasCheckin => 'Tage mit Check-in';

  @override
  String get previoAnimoMedio => 'Durchschnittliche Stimmung';

  @override
  String get previoFatigaMedia => 'Durchschnittliche Fatigue';

  @override
  String get previoSintomasDistintos => 'Verschiedene Symptome';

  @override
  String get previoDiasDolor => 'Tage mit Schmerzen';

  @override
  String get previoMedsConToma => 'Mindestens einmal eingenommene Medikamente';

  @override
  String get previoNochesSueno => 'Schlafnächte';

  @override
  String get previoDiasVb => 'Tage mit Blase/Darm';

  @override
  String previoDeN(String a, String b) {
    return '$a von $b';
  }

  @override
  String get masDiario => 'Tagebuch';

  @override
  String get masDiarioSub => 'Eine freie Notiz pro Tag, ganz nach dir';

  @override
  String get masSuenoSub =>
      'Wann du ins Bett gehst und aufstehst, und Aufwachen';

  @override
  String get masFatigaSub => 'Kurzer Fragebogen zur Auswirkung der Fatigue';

  @override
  String get masPddsSub => 'Selbsteinschätzung deiner Behinderung, 0 bis 8';

  @override
  String get masVbSub => 'Blasen- und Darmbeschwerden, diskret';

  @override
  String get masCaidasSub =>
      'Stürze und Stolpern notieren, und ob es Verletzungen gab';

  @override
  String get masDolorSub =>
      'Markiere auf der Silhouette, wo und wie stark es wehtut';

  @override
  String get masMedicacion => 'Medikation';

  @override
  String get masMedicacionSub => 'Behandlungen, Einnahmen und Erinnerung';

  @override
  String get masInyeccion => 'Injektion';

  @override
  String get masInyeccionSub => 'Rotation der Einstichstelle';

  @override
  String get masCitas => 'Arzttermine';

  @override
  String get masCitasSub => 'Nächste Besuche, mit Erinnerung und Kalender';

  @override
  String get masPreguntas => 'Fragen für die Sprechstunde';

  @override
  String get masPreguntasSub =>
      'Notiere Fragen und hake sie ab, wenn sie beantwortet sind';

  @override
  String get masEquipo => 'Behandlungsteam';

  @override
  String get masEquipoSub => 'Deine Kontakte, mit Anruf-Taste';

  @override
  String get masUrgencias => 'Notfallkarte';

  @override
  String get masUrgenciasSub =>
      'Das Wichtigste zum Vorzeigen in der Notaufnahme';

  @override
  String get masAsociaciones => 'Verbände';

  @override
  String get masAsociacionesSub => 'MS-Verbände in Spanien, mit Anruf und Web';

  @override
  String get masAjustesSub => 'Erinnerung, deine Daten und Über';

  @override
  String get guardar => 'Speichern';

  @override
  String get intensidadNo => 'Nein';

  @override
  String get intensidadLeve => 'Leicht';

  @override
  String get intensidadMod => 'Mäßig';

  @override
  String get intensidadInt => 'Stark';

  @override
  String get catNeuroMotor => 'Neurologisch und motorisch';

  @override
  String get catVision => 'Sehen';

  @override
  String get catCognicion => 'Kognition';

  @override
  String get catHabla => 'Sprechen und Schlucken';

  @override
  String get catVejigaIntimidad => 'Blase, Darm und Intimität';

  @override
  String get catEnergiaCalor => 'Energie und Hitze';

  @override
  String get sintHormigueo => 'Kribbeln oder Taubheit';

  @override
  String get sintEspasticidad => 'Spastik oder Steifheit';

  @override
  String get sintDebilidad => 'Muskelschwäche';

  @override
  String get sintTemblor => 'Tremor';

  @override
  String get sintCoordinacion => 'Mangelnde Koordination (Ataxie)';

  @override
  String get sintEquilibrio => 'Gleichgewichtsprobleme';

  @override
  String get sintVertigo => 'Schwindel';

  @override
  String get sintDolor => 'Neuropathischer Schmerz';

  @override
  String get sintAbrazo => 'MS-Umarmung (Engegefühl am Rumpf)';

  @override
  String get sintVisionBorrosa => 'Verschwommenes Sehen';

  @override
  String get sintVisionDoble => 'Doppeltsehen';

  @override
  String get sintNeuritis => 'Schmerz oder Sehverlust auf einem Auge';

  @override
  String get sintNiebla => 'Gehirnnebel (Konzentration oder Gedächtnis)';

  @override
  String get sintHabla => 'Sprechschwierigkeiten';

  @override
  String get sintTragar => 'Schluckbeschwerden';

  @override
  String get sintVejiga => 'Blasenprobleme (Drang oder Häufigkeit)';

  @override
  String get sintIntestino => 'Verstopfung oder Darmprobleme';

  @override
  String get sintSexual => 'Intimitäts- oder Sexualprobleme';

  @override
  String get sintSueno => 'Schlechte Schlafqualität';

  @override
  String get sintCalor => 'Hitzeempfindlichkeit';

  @override
  String get broteTitulo => 'Schub erfassen';

  @override
  String get broteDesencadenante => 'Fieber, Infektion oder Hitze/Anstrengung?';

  @override
  String get broteDesencadenanteSub => 'Auslöser eines Pseudoschubs';

  @override
  String get broteMayor24h => 'Dauert es länger als 24 Stunden?';

  @override
  String get broteSintomaNuevo =>
      'Ist es ein neues oder sich verschlechterndes Symptom?';

  @override
  String get broteNotaLabel => 'Notiz (optional)';

  @override
  String get broteNotaHint => 'Welches Symptom, seit wann…';

  @override
  String get broteGuardar => 'Schub speichern';

  @override
  String get broteCatBrote => 'Möglicher Schub';

  @override
  String get broteCatPseudobrote => 'Möglicher Pseudoschub';

  @override
  String get broteCatVigilar => 'Unter Beobachtung';

  @override
  String get broteTituloBrote => 'Passt zu einem Schub';

  @override
  String get broteTituloPseudobrote => 'Könnte ein Pseudoschub sein';

  @override
  String get broteTituloVigilar => 'Noch zu früh, um es zu sagen';

  @override
  String get broteConsejoBrote =>
      'Ein neues oder sich verschlechterndes Symptom, das länger als 24 Stunden anhält und keinen klaren Auslöser hat (Fieber, Infektion, Hitze…), passt zum Muster eines Schubs. Nimm bald Kontakt zu deinem Neurologen oder der MS-Pflegekraft auf.';

  @override
  String get broteConsejoPseudobrote =>
      'Ein Auslöser wie Fieber, eine Infektion (sehr oft der Harnwege), Hitze oder Anstrengung (Uhthoff-Phänomen) kann deine Symptome verschlechtern, ohne dass ein neuer Schaden entsteht. Behebe die Ursache: behandle die Infektion, kühle dich ab, trinke ausreichend und ruhe dich aus. Wichtig: Ein Auslöser schließt einen echten Schub nicht aus; wenn das Symptom stark oder neu ist oder sich nach Behebung der Ursache nicht bessert, ruf dein MS-Team an.';

  @override
  String get broteConsejoVigilar =>
      'Beobachte den Verlauf. Wenn ein neues oder sich verschlechterndes Symptom länger als 24 Stunden ohne klaren Auslöser anhält, behandle es als möglichen Schub und ruf deinen Neurologen an. Tritt es sehr plötzlich auf oder ist es schwer, warte nicht.';

  @override
  String get broteAviso =>
      'Dies ist eine Orientierung, keine Diagnose. Bei schweren oder sehr plötzlich auftretenden Anzeichen (Sehverlust, starke Schwäche, Schwierigkeiten beim Sprechen, Schlucken oder Gehen, Gleichgewichtsstörungen) suche dringend ärztliche Hilfe.';

  @override
  String get pddsTitulo => 'Behinderung (PDDS)';

  @override
  String get pddsEvolucion => 'Verlauf (0–8)';

  @override
  String get pddsEvolucionPie =>
      'Je höher die Zahl, desto größer die Behinderung. Von der ältesten (links) bis zur neuesten.';

  @override
  String get pddsFabLabel => 'Stufe erfassen';

  @override
  String get pddsTarjetaTitulo => 'Behinderungsgrad (PDDS)';

  @override
  String get pddsVacio =>
      'Eine Selbsteinschätzung deiner Behinderung in 9 Stufen, von 0 (normal) bis 8 (bettlägerig). Nützlich, um deinem Neurologen den Verlauf zu zeigen; sie ersetzt nicht seine Beurteilung.';

  @override
  String pddsUltimoPie(String fecha) {
    return 'Zuletzt: $fecha. Je höher die Zahl, desto größer die Behinderung.';
  }

  @override
  String get pddsSelectorTitulo => 'PDDS-Stufe';

  @override
  String get pddsPregunta => 'Was beschreibt deine Situation heute am besten?';

  @override
  String get pddsNivel0 => 'Normal';

  @override
  String get pddsNivel1 => 'Leichte Behinderung';

  @override
  String get pddsNivel2 => 'Mäßige Behinderung';

  @override
  String get pddsNivel3 => 'Schwierigkeiten beim Gehen';

  @override
  String get pddsNivel4 => 'Gelegentlich Gehstock';

  @override
  String get pddsNivel5 => 'Ständig Gehstock';

  @override
  String get pddsNivel6 => 'Stütze auf beiden Seiten';

  @override
  String get pddsNivel7 => 'Rollstuhl';

  @override
  String get pddsNivel8 => 'Bettlägerig';

  @override
  String get pddsDesc0 =>
      'Keine Symptome oder nur leichte Beschwerden (zum Beispiel sensible), die meine Aktivität nicht einschränken.';

  @override
  String get pddsDesc1 =>
      'Ich habe einige MS-Symptome, aber sie schränken meine Aktivität nicht ein.';

  @override
  String get pddsDesc2 =>
      'Die Symptome schränken einige Aktivitäten ein, aber ich gehe problemlos.';

  @override
  String get pddsDesc3 =>
      'MS erschwert mir das Gehen, aber ich brauche noch keinen Gehstock oder Stütze.';

  @override
  String get pddsDesc4 =>
      'Ich nutze einen Gehstock oder eine Stütze zum Gehen, vor allem außer Haus oder auf langen Strecken.';

  @override
  String get pddsDesc5 =>
      'Ich brauche einen Gehstock oder eine Stütze für fast alles, auch auf kurzen Strecken.';

  @override
  String get pddsDesc6 =>
      'Ich brauche eine Stütze auf beiden Seiten (zwei Gehstöcke, Krücken oder einen Rollator) zum Gehen.';

  @override
  String get pddsDesc7 =>
      'Ich bewege mich meist im Rollstuhl oder Scooter; ich mache nur ein paar Schritte.';

  @override
  String get pddsDesc8 => 'Ich verbringe den größten Teil des Tages im Bett.';

  @override
  String get fatigaMfisTitulo => 'Fatigue (MFIS-5)';

  @override
  String get mfisEvolucion => 'Verlauf (0–20)';

  @override
  String get mfisEvolucionPie =>
      'Je höher die Zahl, desto größer der Einfluss der Fatigue. Von der ältesten (links) bis zur neuesten.';

  @override
  String get mfisFabLabel => 'Fragebogen ausfüllen';

  @override
  String get mfisTarjetaTitulo => 'Einfluss der Fatigue (MFIS-5)';

  @override
  String get mfisVacio =>
      'Ein Fragebogen mit 5 Fragen dazu, wie dich die Fatigue in den letzten 4 Wochen beeinträchtigt hat. Nützlich, um deinem Neurologen den Verlauf zu zeigen.';

  @override
  String mfisUltimoPie(String fecha) {
    return 'Zuletzt: $fecha. Je höher die Zahl, desto größer der Einfluss.';
  }

  @override
  String get mfisEnunciado =>
      'Wie oft hat deine Fatigue in den letzten 4 Wochen dazu geführt, dass…';

  @override
  String get mfisEscala => '0 = Nie · 4 = Fast immer';

  @override
  String mfisTotal(int total) {
    return 'Gesamt: $total/20';
  }

  @override
  String get mfisItem0 => 'du weniger wach warst?';

  @override
  String get mfisItem1 =>
      'deine Fähigkeit, Dinge außer Haus zu erledigen, eingeschränkt war?';

  @override
  String get mfisItem2 =>
      'es dir schwerfiel, körperliche Anstrengung über längere Zeit aufrechtzuerhalten?';

  @override
  String get mfisItem3 =>
      'du weniger in der Lage warst, Aufgaben mit körperlicher Anstrengung abzuschließen?';

  @override
  String get mfisItem4 => 'es dir schwerfiel, dich zu konzentrieren?';

  @override
  String get mfisResp0 => 'Nie';

  @override
  String get mfisResp1 => 'Selten';

  @override
  String get mfisResp2 => 'Manchmal';

  @override
  String get mfisResp3 => 'Oft';

  @override
  String get mfisResp4 => 'Fast immer';

  @override
  String get notaOpcional => 'Notiz (optional)';

  @override
  String get eliminar => 'Löschen';

  @override
  String get campoFecha => 'Datum';

  @override
  String get caidasTitulo => 'Stürze';

  @override
  String get caidasVacio =>
      'Du hast noch keinen Sturz erfasst. Tippe auf „Sturz erfassen“, wenn einer passiert; das Mitzählen hilft deinem Neurologen, das Risiko einzuschätzen.';

  @override
  String get caidasFab => 'Sturz erfassen';

  @override
  String get caidasResumenTitulo => 'Erfasste Stürze';

  @override
  String caidasResumenPie(int total) {
    return 'in den letzten 90 Tagen ($total insgesamt).';
  }

  @override
  String get caidasLesion => 'Verletzung';

  @override
  String get caidasEditar => 'Sturz bearbeiten';

  @override
  String get caidasNueva => 'Neuer Sturz';

  @override
  String get caidasQuePaso => 'Was ist passiert?';

  @override
  String get caidasSinEspecificar => 'Nicht angegeben';

  @override
  String get caidasHuboLesion => 'Gab es eine Verletzung?';

  @override
  String get caidasHuboLesionSub => 'Prellung, Wunde, Bruch…';

  @override
  String get caidasNotaHint =>
      'z. B. in der Dusche, beim Aufstehen aus dem Bett';

  @override
  String get caidaEquilibrio => 'Gleichgewichtsverlust';

  @override
  String get caidaPierna => 'Nachgeben oder Schwäche eines Beins';

  @override
  String get caidaTropiezo => 'Stolpern über ein Hindernis';

  @override
  String get caidaMareo => 'Schwindel oder Drehschwindel';

  @override
  String get caidaFatiga => 'Müdigkeit oder Schwäche';

  @override
  String get caidaOtro => 'Andere Ursache';

  @override
  String get vbTitulo => 'Blase und Darm';

  @override
  String get vbVejiga => 'Blase';

  @override
  String get vbIntestino => 'Darm';

  @override
  String get vbAyuda =>
      'Markiere, wie es heute war. Dein MS-Team sieht es im Bericht, wenn du es aufnimmst.';

  @override
  String get vbNotaHint => 'z. B. Drang, Verlust, Verstopfung';

  @override
  String get vbEscala0 => 'Keine Beschwerden';

  @override
  String get vbEscala1 => 'Leicht';

  @override
  String get vbEscala2 => 'Mäßig';

  @override
  String get vbEscala3 => 'Ausgeprägt';

  @override
  String get accionLlamar => 'Anrufen';

  @override
  String get editar => 'Bearbeiten';

  @override
  String get anadir => 'Hinzufügen';

  @override
  String get errAbrirMarcador =>
      'Das Wählprogramm konnte nicht geöffnet werden.';

  @override
  String get errAbrirEnlace => 'Der Link konnte nicht geöffnet werden.';

  @override
  String get equipoTitulo => 'Behandlungsteam';

  @override
  String get equipoVacioTitulo => 'Dein Team, griffbereit';

  @override
  String get equipoVacioCuerpo =>
      'Tippe auf „Hinzufügen“, um deinen Neurologen, die MS-Pflegekraft oder das Krankenhaus griffbereit zu haben, mit Anruf-Taste.';

  @override
  String get equipoEditar => 'Kontakt bearbeiten';

  @override
  String get equipoNuevo => 'Neuer Kontakt';

  @override
  String get equipoNombreVacio => 'Gib den Namen des Kontakts ein';

  @override
  String get equipoNombre => 'Name';

  @override
  String get equipoRol => 'Rolle (optional)';

  @override
  String get equipoRolHint => 'z. B. Neurologin · MS-Pflege';

  @override
  String get equipoTelefono => 'Telefon (optional)';

  @override
  String get equipoNotaHint => 'z. B. Krankenhaus, Sprechzeiten, Fallnummer';

  @override
  String get asocTitulo => 'Verbände';

  @override
  String get asocBuscar => 'Nach Name oder Ort suchen';

  @override
  String get asocIntro =>
      'Multiple-Sklerose-Verbände in Spanien. Sie bieten Unterstützung, Rehabilitation und Information. Quelle: Esclerosis Múltiple España.';

  @override
  String get asocWeb => 'Website';

  @override
  String asocVacio(String busqueda) {
    return 'Kein Verband passt zu „$busqueda“.';
  }

  @override
  String get diarioTitulo => 'Tagebuch';

  @override
  String get diarioEscribirHoy => 'Heute schreiben';

  @override
  String get diarioEditarHoy => 'Heute bearbeiten';

  @override
  String get diarioVacioTitulo => 'Dein Tagebuch, ganz nach dir';

  @override
  String get diarioVacioCuerpo =>
      'Schreib mit deinen eigenen Worten, wie der Tag war: was dir aufgefallen ist, wie das Medikament gewirkt hat oder alles, was nicht in den Check-in passt. Es ist nur für dich.';

  @override
  String get diarioHint => 'Schreib, wie der Tag war…';

  @override
  String get pregTitulo => 'Fragen für den Arztbesuch';

  @override
  String pregPendientes(int n) {
    return 'Offen · $n';
  }

  @override
  String get pregResueltas => 'Beantwortet';

  @override
  String get pregMarcarPendiente => 'Als offen markieren';

  @override
  String get pregMarcarResuelta => 'Als beantwortet markieren';

  @override
  String get pregVacioTitulo => 'Was auch immer du fragen möchtest';

  @override
  String get pregVacioCuerpo =>
      'Notiere hier die Fragen, die zwischen den Besuchen aufkommen, und markiere sie als beantwortet, sobald sie geklärt sind. So kommst du beim Arztbesuch nicht ohne sie an.';

  @override
  String get pregEditar => 'Frage bearbeiten';

  @override
  String get pregNueva => 'Neue Frage';

  @override
  String get pregVacia => 'Schreib die Frage';

  @override
  String get pregLabel => 'Frage';

  @override
  String get pregHint => 'z. B. Ist die Müdigkeit am Nachmittag normal?';

  @override
  String get campoNombre => 'Name';

  @override
  String get medTitulo => 'Medikamente';

  @override
  String get medVacioTitulo => 'Noch keine Medikamente';

  @override
  String get medVacioCuerpo =>
      'Tippe auf „Hinzufügen“, um deine Basistherapie, Steroide oder symptomatischen Medikamente zu erfassen und die Einnahme zu verfolgen.';

  @override
  String get medEditar => 'Medikament bearbeiten';

  @override
  String get medNuevo => 'Neues Medikament';

  @override
  String get medNombreVacio => 'Gib den Namen des Medikaments ein';

  @override
  String get medTipo => 'Art';

  @override
  String get medDosis => 'Dosis (optional)';

  @override
  String get medDosisHint => 'z. B. 20 mg';

  @override
  String get medPauta => 'Einnahme (optional)';

  @override
  String get medPautaHint => 'z. B. 1-mal täglich · wöchentliche Injektion';

  @override
  String get medTipoTme => 'Basistherapie';

  @override
  String get medTipoEsteroide => 'Steroid';

  @override
  String get medTipoSintomatico => 'Symptomatisch';

  @override
  String get citasTitulo => 'Arzttermine';

  @override
  String get citasSinCalendario => 'Keine Kalender-App gefunden.';

  @override
  String get citasProximas => 'Anstehend';

  @override
  String get citasPasadas => 'Vergangen';

  @override
  String get citasAlCalendario => 'Zum Kalender hinzufügen';

  @override
  String get citasVacioTitulo => 'Deine nächsten Termine';

  @override
  String get citasVacioCuerpo =>
      'Tippe auf „Hinzufügen“, um einen Besuch einzutragen und am Tag davor eine Erinnerung zu erhalten. Danach kannst du ihn mit einem Tipp zu deinem Kalender hinzufügen.';

  @override
  String get citasEditar => 'Termin bearbeiten';

  @override
  String get citasNueva => 'Neuer Termin';

  @override
  String get citasTituloVacio => 'Schreib, wofür der Termin ist';

  @override
  String get citasPara => 'Wofür';

  @override
  String get citasParaHint => 'z. B. Neurologie · MRT · Reha';

  @override
  String get citasLugar => 'Ort (optional)';

  @override
  String get citasLugarHint => 'z. B. Krankenhaus · Raum 3';

  @override
  String get citasNotaHint => 'z. B. Befunde mitbringen, nüchtern kommen';

  @override
  String citasAvisoTitulo(String titulo) {
    return 'Termin: $titulo';
  }

  @override
  String get suenoTitulo => 'Schlaf';

  @override
  String get suenoAMano => 'Manuell';

  @override
  String get suenoEstaNoche => 'Heute Nacht';

  @override
  String get suenoMeAcoste => 'Zu Bett gegangen';

  @override
  String get suenoMeLevante => 'Aufgestanden';

  @override
  String suenoHasDormido(String dur) {
    return 'Du hast $dur geschlafen';
  }

  @override
  String get suenoVoyDormir => 'Ich gehe schlafen';

  @override
  String get suenoMeLevanto => 'Ich stehe auf';

  @override
  String get suenoDespertares => 'Aufwachen';

  @override
  String get suenoUnoMenos => 'Eins weniger';

  @override
  String get suenoUnoMas => 'Eins mehr';

  @override
  String get suenoEditarHoras => 'Zeiten manuell bearbeiten';

  @override
  String get suenoHorasDormidas => 'Geschlafene Stunden';

  @override
  String suenoNNoches(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Nächte',
      one: '1 Nacht',
    );
    return '$_temp0';
  }

  @override
  String suenoMediaPie(String dur) {
    return 'Durchschnitt $dur · von der ältesten Nacht (links) bis heute (rechts)';
  }

  @override
  String suenoAcosteALas(String hora) {
    return 'Zu Bett gegangen um $hora';
  }

  @override
  String get suenoSinHoras => 'Keine Zeiten';

  @override
  String suenoNDespertares(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Mal aufgewacht',
      one: '1 Mal aufgewacht',
    );
    return '$_temp0';
  }

  @override
  String get suenoEditorTitulo => 'Schlafzeiten';

  @override
  String get suenoNocheDel => 'Nacht vom';

  @override
  String get suenoDiaSiguiente => 'des Folgetags';

  @override
  String suenoDormirias(String dur) {
    return 'Du würdest $dur schlafen';
  }

  @override
  String get calBueno => 'Gute Erholung';

  @override
  String get calAceptable => 'Akzeptable Erholung';

  @override
  String get calJusto => 'Gerade ausreichende Erholung';

  @override
  String get calMalo => 'Schlechte Erholung';

  @override
  String get aMano => 'Manuell';

  @override
  String get inyTitulo => 'Injektion';

  @override
  String inyRegistrada(String sitio) {
    return 'Injektion erfasst: $sitio';
  }

  @override
  String get inyZonas => 'Stellen';

  @override
  String get inySugerida => 'Nächste empfohlene Stelle';

  @override
  String get inySugeridaPie => 'Die, die du am längsten nicht benutzt hast.';

  @override
  String get inyRegistrarHoy => 'Heute hier erfassen';

  @override
  String inyUltimaVez(String x) {
    return 'Letztes Mal: $x';
  }

  @override
  String get inyRegistrar => 'Erfassen';

  @override
  String get inyEditar => 'Injektion bearbeiten';

  @override
  String get inyNueva => 'Neue Injektion';

  @override
  String get inyZona => 'Stelle';

  @override
  String get inyNotaHint => 'z. B. Beschwerden, Rötung';

  @override
  String get inyNunca => 'nie';

  @override
  String get inyHoy => 'heute';

  @override
  String get inyAyer => 'gestern';

  @override
  String inyHaceDias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'vor $n Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get inyMusloIzq => 'Linker Oberschenkel';

  @override
  String get inyMusloDer => 'Rechter Oberschenkel';

  @override
  String get inyAbdomenIzq => 'Linker Bauch';

  @override
  String get inyAbdomenDer => 'Rechter Bauch';

  @override
  String get inyBrazoIzq => 'Linker Arm';

  @override
  String get inyBrazoDer => 'Rechter Arm';

  @override
  String get inyGluteoIzq => 'Linkes Gesäß';

  @override
  String get inyGluteoDer => 'Rechtes Gesäß';

  @override
  String get campoTelefono => 'Telefon';

  @override
  String get urgTitulo => 'Notfallkarte';

  @override
  String get urgPdfError => 'Das PDF konnte nicht erstellt werden.';

  @override
  String get urgAyuda =>
      'Zeig sie in der Notaufnahme oder teile sie als PDF zum Ausdrucken. Es sind die Angaben, die du machst; sie ersetzen nicht deine Krankenakte.';

  @override
  String get urgGenerando => 'Wird erstellt…';

  @override
  String get urgCompartir => 'PDF teilen';

  @override
  String get urgVacioTitulo => 'Du hast die Karte noch nicht ausgefüllt';

  @override
  String get urgVacioCuerpo =>
      'Notiere deine Diagnose, Allergien, Blutgruppe, Hinweise und einen Kontakt. Die Behandlung wird nur aus deinen Medikamenten übernommen.';

  @override
  String get urgRellenar => 'Ausfüllen';

  @override
  String get urgSubcabecera => 'Person mit Multipler Sklerose (MS)';

  @override
  String get urgAvisos => 'Wichtige Hinweise';

  @override
  String get urgDiagnostico => 'Diagnose';

  @override
  String get urgGrupo => 'Blutgruppe';

  @override
  String get urgAlergias => 'Allergien';

  @override
  String get urgTratamiento => 'Aktuelle Behandlung';

  @override
  String get urgContacto => 'Notfallkontakt';

  @override
  String get urgEmDefault => 'Multiple Sklerose';

  @override
  String get urgDiagLabel => 'Diagnose / MS-Typ';

  @override
  String get urgDiagHint => 'z. B. schubförmig-remittierende MS';

  @override
  String get urgAlergiasHint => 'Medikamente, Latex… oder „keine bekannt“';

  @override
  String get urgAvisosHint => 'z. B. unter immunsuppressiver Behandlung';

  @override
  String get urgDelEquipo => 'Aus dem Team';

  @override
  String get urgSinContactos => 'Du hast keine Kontakte in deinem Team.';

  @override
  String get dolorTitulo => 'Schmerzkarte';

  @override
  String get dolorElegirDia => 'Tag wählen';

  @override
  String dolorDia(String fecha) {
    return 'Tag: $fecha';
  }

  @override
  String dolorDiaHoy(String fecha) {
    return 'Tag: $fecha (heute)';
  }

  @override
  String dolorInstruccion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Zonen markiert',
      one: '1 Zone markiert',
    );
    return 'Tippe auf eine Zone, um Schmerz zu markieren; jeder Tipp erhöht die Intensität und springt wieder auf null. $_temp0.';
  }

  @override
  String get dolorFrente => 'Vorne';

  @override
  String get dolorEspalda => 'Rücken';

  @override
  String get dolorDiasConDolor => 'Tage mit Schmerz';

  @override
  String dolorNZonas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Zonen',
      one: '1 Zone',
    );
    return '$_temp0';
  }

  @override
  String get escDolor0 => 'Kein Schmerz';

  @override
  String get escDolor1 => 'Leicht';

  @override
  String get escDolor2 => 'Mäßig';

  @override
  String get escDolor3 => 'Stark';

  @override
  String get zdCabeza => 'Kopf';

  @override
  String get zdCuello => 'Hals';

  @override
  String get zdHombroIzq => 'Linke Schulter';

  @override
  String get zdHombroDer => 'Rechte Schulter';

  @override
  String get zdPecho => 'Brust';

  @override
  String get zdBrazoIzq => 'Linker Arm';

  @override
  String get zdBrazoDer => 'Rechter Arm';

  @override
  String get zdAbdomen => 'Bauch';

  @override
  String get zdManoIzq => 'Linke Hand';

  @override
  String get zdManoDer => 'Rechte Hand';

  @override
  String get zdMusloIzq => 'Linker Oberschenkel';

  @override
  String get zdMusloDer => 'Rechter Oberschenkel';

  @override
  String get zdRodillaIzq => 'Linkes Knie';

  @override
  String get zdRodillaDer => 'Rechtes Knie';

  @override
  String get zdPiernaIzq => 'Linkes Bein';

  @override
  String get zdPiernaDer => 'Rechtes Bein';

  @override
  String get zdPieIzq => 'Linker Fuß';

  @override
  String get zdPieDer => 'Rechter Fuß';

  @override
  String get zdNuca => 'Nacken';

  @override
  String get zdEspaldaAlta => 'Oberer Rücken';

  @override
  String get zdEspaldaMedia => 'Mittlerer Rücken';

  @override
  String get zdLumbar => 'Lendenbereich';

  @override
  String get zdGluteoIzq => 'Linkes Gesäß';

  @override
  String get zdGluteoDer => 'Rechtes Gesäß';

  @override
  String get zdGemeloIzq => 'Linke Wade';

  @override
  String get zdGemeloDer => 'Rechte Wade';

  @override
  String get pdfSinDatos => 'keine Daten';

  @override
  String get pdfInfDocTitulo => 'Diario EM — Bericht für die Neurologie';

  @override
  String pdfInfSubject(Object desde, Object hasta) {
    return 'Zusammenfassung des Zeitraums $desde bis $hasta';
  }

  @override
  String pdfInfPie(Object pagina, Object total) {
    return 'Erstellt vom Inhaber mit Diario EM · Seite $pagina von $total';
  }

  @override
  String get pdfInfEncTitulo => 'Bericht für die Neurologie';

  @override
  String pdfInfPeriodo(Object desde, Object hasta, Object n) {
    return 'Zeitraum vom $desde bis $hasta ($n Tage)';
  }

  @override
  String pdfInfGenerado(Object fecha) {
    return 'Erstellt am $fecha';
  }

  @override
  String get pdfInfSinRegistros => 'Keine Einträge im Zeitraum.';

  @override
  String get pdfInfAviso =>
      'Diese Daten werden von der Person selbst erfasst, um ihren Alltag zu verfolgen; sie sind keine Diagnose und ersetzen keine ärztliche Beurteilung. Sie dienen zur Begleitung des Termins mit dem MS-Team.';

  @override
  String get pdfInfResumen => 'Zusammenfassung des Zeitraums';

  @override
  String pdfInfDiasCheckin(Object a, Object b) {
    return 'Tage mit Check-in: $a von $b';
  }

  @override
  String pdfInfAnimoMedio(Object x) {
    return 'Durchschnittliche Stimmung: $x';
  }

  @override
  String pdfInfFatigaMedia(Object x) {
    return 'Durchschnittliche Fatigue: $x';
  }

  @override
  String pdfInfMedia(Object etq, Object max, Object v) {
    return '$v von $max ($etq)';
  }

  @override
  String get pdfInfSintomas => 'Symptome';

  @override
  String get pdfInfColSintoma => 'Symptom';

  @override
  String get pdfInfColDias => 'Tage';

  @override
  String get pdfInfColIntensidad => 'Durchschnittl. Intensität (von 3)';

  @override
  String pdfInfDolorDias(Object n) {
    return 'Tage mit erfasstem Schmerz: $n';
  }

  @override
  String get pdfInfColZona => 'Zone';

  @override
  String get pdfInfBrotes => 'Erfasste mögliche Schübe';

  @override
  String get pdfInfColFecha => 'Datum';

  @override
  String get pdfInfColTriaje => 'Triage';

  @override
  String get pdfInfColDetalles => 'Details';

  @override
  String get pdfInfBrDesencadenante => 'mit Auslöser (Fieber/Hitze…)';

  @override
  String get pdfInfBr24h => 'mehr als 24 h';

  @override
  String get pdfInfBrNuevo => 'neues oder schlimmeres Symptom';

  @override
  String pdfInfCaidasReg(Object total) {
    return 'Erfasste Stürze: $total';
  }

  @override
  String pdfInfCaidasEnDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias verschiedenen Tagen',
      one: '1 verschiedenen Tag',
    );
    return ' an $_temp0';
  }

  @override
  String pdfInfCaidasLesion(Object n) {
    return 'Mit Verletzung: $n';
  }

  @override
  String get pdfInfAdherencia => 'Medikamente und Einnahmetreue';

  @override
  String get pdfInfColMed => 'Medikament';

  @override
  String get pdfInfColTipo => 'Art';

  @override
  String get pdfInfColDiasToma => 'Tage mit Einnahme';

  @override
  String pdfInfAdhDias(Object a, Object b) {
    return '$a von $b';
  }

  @override
  String pdfInfSuenoNoches(Object n) {
    return 'Erfasste Nächte: $n';
  }

  @override
  String pdfInfSuenoDuracion(Object x) {
    return 'Durchschnittliche Dauer: $x';
  }

  @override
  String pdfInfSuenoDespertares(Object x) {
    return 'Durchschnittliches Aufwachen pro Nacht: $x';
  }

  @override
  String pdfInfSuenoValoracion(Object etq) {
    return 'Durchschnittliche Bewertung: $etq';
  }

  @override
  String pdfInfFatUltimo(Object n) {
    return 'Letztes Ergebnis: $n von 20';
  }

  @override
  String pdfInfFecha(Object fecha) {
    return ' ($fecha)';
  }

  @override
  String pdfInfFatCuestionarios(Object n) {
    return 'Fragebögen im Zeitraum: $n';
  }

  @override
  String get pdfInfFatNota =>
      'Je höher die Punktzahl, desto größer der Einfluss der Fatigue (0–20).';

  @override
  String get pdfInfPddsTitulo => 'Behinderung (PDDS, Selbsteinschätzung)';

  @override
  String pdfInfPddsUltimo(Object etq, Object n) {
    return 'Letzte Stufe: $n von 8 — $etq';
  }

  @override
  String pdfInfPddsRegistros(Object n) {
    return 'Einträge im Zeitraum: $n';
  }

  @override
  String get pdfInfPddsNota =>
      'Selbsteinschätzungsskala (0 normal … 8 bettlägerig); orientierend, ersetzt nicht den EDSS aus der Sprechstunde.';

  @override
  String pdfInfVbDias(Object n) {
    return 'Erfasste Tage: $n';
  }

  @override
  String pdfInfVbSin(Object nombre) {
    return '$nombre: keine Beschwerden erfasst';
  }

  @override
  String pdfInfVbCon(String nombre, int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias Tagen',
      one: '1 Tag',
    );
    return '$nombre: Beschwerden an $_temp0';
  }

  @override
  String pdfInfVbMedia(Object media) {
    return ', durchschnittliche Intensität $media von 3';
  }

  @override
  String get pdfUrgDocTitulo => 'Diario EM — Notfallkarte';

  @override
  String get pdfUrgDocSubject => 'Notfallkarte (Multiple Sklerose)';

  @override
  String get pdfUrgPie =>
      'Von der Person selbst mit Diario EM bereitgestellte Angaben. Sie ersetzen nicht die Krankenakte; bitte mit dem medizinischen Team überprüfen, sobald möglich.';

  @override
  String pdfUrgActualizada(Object fecha) {
    return 'Aktualisiert am $fecha';
  }
}
