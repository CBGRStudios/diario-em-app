// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get navHoy => 'Oggi';

  @override
  String get navHistorial => 'Cronologia';

  @override
  String get navInforme => 'Report';

  @override
  String get navMas => 'Altro';

  @override
  String get ajustesIdioma => 'Lingua';

  @override
  String get ajustesIdiomaAuto => 'Automatico (sistema)';

  @override
  String get checkinGuardado => 'Check-in di oggi salvato';

  @override
  String get hoyComoEstas => 'Come stai oggi?';

  @override
  String get hoyTodoAnotado => 'Tutto annotato per oggi';

  @override
  String get hoyCheckinTitulo => 'Il tuo check-in di oggi';

  @override
  String get hoyCheckinSubtitulo => 'Umore, fatica e una nota. Un tocco.';

  @override
  String get hoyHacerCheckin => 'Fai il check-in';

  @override
  String get hoyEditarCheckin => 'Modifica il check-in di oggi';

  @override
  String get hoySintomasTitulo => 'Sintomi di oggi';

  @override
  String get hoyTocaRegistrar => 'Tocca per registrare';

  @override
  String hoySintomasRegistrados(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registrati',
      one: '1 registrato',
    );
    return '$_temp0';
  }

  @override
  String get hoyBroteTitulo => 'Registra una ricaduta';

  @override
  String get hoyBroteSubtitulo => 'Un sintomo nuovo o che peggiora?';

  @override
  String get hoyRachaEmpieza => 'Inizia oggi la tua serie';

  @override
  String hoyRacha(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Serie di $count giorni',
      one: 'Serie di 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get hoyPatronesTitulo => 'I tuoi schemi';

  @override
  String hoyPatronesProgreso(int dias, int min) {
    return 'Hai $dias giorni su $min con un check-in. Continua a registrare e qui vedrai possibili relazioni (per esempio, tra il caldo e la tua fatica).';
  }

  @override
  String hoyPatronesSinRelaciones(int dias) {
    return 'Con i tuoi $dias giorni registrati, per ora non ci sono relazioni chiare nei tuoi dati.';
  }

  @override
  String hoyPatronesSegun(String fuerza, int n) {
    return 'Relazione $fuerza, in base a $n giorni.';
  }

  @override
  String get hoyRelacionFuerte => 'forte';

  @override
  String get hoyRelacionModerada => 'moderata';

  @override
  String get hoyPatronesAviso =>
      'Sono possibili relazioni nei tuoi dati, non cause. Parlane con il tuo neurologo.';

  @override
  String get ajustesTitulo => 'Impostazioni';

  @override
  String get ajustesRecordatorio => 'Promemoria';

  @override
  String get recordatorioDiario => 'Promemoria giornaliero dei farmaci';

  @override
  String get recordatorioSub => 'Una notifica al giorno, sul dispositivo';

  @override
  String get hora => 'Ora';

  @override
  String get ajustesAvisoPermiso =>
      'Attiva le notifiche dell\'app nelle impostazioni del telefono per usare il promemoria.';

  @override
  String get ajustesApariencia => 'Aspetto';

  @override
  String get ajustesTema => 'Tema';

  @override
  String get temaClaro => 'Chiaro';

  @override
  String get temaAuto => 'Auto';

  @override
  String get temaOscuro => 'Scuro';

  @override
  String get tamanoTexto => 'Dimensione del testo';

  @override
  String get escalaNormal => 'Normale';

  @override
  String get escalaGrande => 'Grande';

  @override
  String get escalaMuyGrande => 'Molto grande';

  @override
  String get ajustesTusDatos => 'I tuoi dati';

  @override
  String get borrarMisDatos => 'Elimina tutti i miei dati';

  @override
  String get noSePuedeDeshacer => 'Non è reversibile';

  @override
  String get borrarTitulo => 'Eliminare tutti i tuoi dati?';

  @override
  String get borrarCuerpo =>
      'I tuoi check-in, sintomi, ricadute, farmaci e contatti verranno eliminati da questo dispositivo. Non è reversibile.';

  @override
  String get cancelar => 'Annulla';

  @override
  String get borrarTodo => 'Elimina tutto';

  @override
  String get borradoHecho => 'Tutti i tuoi dati sono stati eliminati';

  @override
  String get ajustesCopia => 'Backup';

  @override
  String get exportarCopia => 'Esporta backup';

  @override
  String get exportarSub => 'Salva i tuoi dati in un file';

  @override
  String get restaurarCopia => 'Ripristina backup';

  @override
  String get restaurarSub => 'Sostituisci i tuoi dati con quelli di un file';

  @override
  String get copiaNota =>
      'Poiché tutto è salvato solo su questo telefono, esporta ogni tanto per non perdere la cronologia se cambi telefono.';

  @override
  String get backupShareSubject => 'Backup di Diario EM';

  @override
  String get backupErrorCrear => 'Impossibile creare il backup.';

  @override
  String get backupErrorLeer => 'Impossibile leggere il file.';

  @override
  String get restaurarTitulo => 'Ripristinare questo backup?';

  @override
  String get restaurarCuerpo =>
      'I tuoi dati attuali verranno sostituiti con quelli del backup. Non è reversibile.';

  @override
  String get restaurarBoton => 'Ripristina';

  @override
  String get backupRestaurada => 'Backup ripristinato.';

  @override
  String get backupErrorRestaurar => 'Impossibile ripristinare il backup.';

  @override
  String get avisoNoAbrirEnlace => 'Impossibile aprire il link.';

  @override
  String get ajustesApoyar => 'Sostieni';

  @override
  String get apoyarTitulo => 'Sostieni lo sviluppo';

  @override
  String get apoyarCuerpo =>
      'Diario EM è gratuito e lo resterà. Se ti è utile e ti va, puoi offrire un caffè per sostenere lo sviluppo. È del tutto facoltativo e non sblocca nulla.';

  @override
  String get apoyarBoton => 'Offri un caffè';

  @override
  String get ajustesAcercaDe => 'Informazioni';

  @override
  String acercaVersion(String version) {
    return 'Diario EM · versione $version';
  }

  @override
  String get acercaLocal =>
      'Tutto ciò che registri è salvato solo su questo dispositivo: senza account, senza server e senza inviare nulla a internet. Se disinstalli l\'app o ne cancelli i dati, vanno persi.';

  @override
  String get acercaNoMedico => 'Non è un dispositivo medico.';

  @override
  String get acercaDescripcion =>
      'Diario EM è un diario per seguire il tuo quotidiano e portarlo alla visita; non è una diagnosi e non sostituisce il tuo team medico.';

  @override
  String get acercaPrivacidad => 'Informativa sulla privacy';

  @override
  String get animoMal => 'Male';

  @override
  String get animoRegular => 'Normale';

  @override
  String get animoBien => 'Bene';

  @override
  String get fatigaNada => 'Nessuna';

  @override
  String get fatigaPoca => 'Poca';

  @override
  String get fatigaMedia => 'Media';

  @override
  String get fatigaMucha => 'Molta';

  @override
  String get calorNada => 'Nessuno';

  @override
  String get calorAlgo => 'Un po\'';

  @override
  String get calorBastante => 'Abbastanza';

  @override
  String get calorMucho => 'Molto';

  @override
  String get etqFatiga => 'Fatica';

  @override
  String get etqCalor => 'Caldo';

  @override
  String get rango30 => '30 giorni';

  @override
  String get rango90 => '90 giorni';

  @override
  String get rango6meses => '6 mesi';

  @override
  String get rango1ano => '1 anno';

  @override
  String get rangoTodo => 'Tutto';

  @override
  String get histVacioTitulo => 'Ancora niente da mostrare';

  @override
  String get histVacioCuerpo =>
      'Fai il check-in per qualche giorno e qui vedrai la tua evoluzione.';

  @override
  String get histTendencias => 'Tendenze';

  @override
  String get histFatigaTitulo => 'Fatica (0 nessuna – 3 molta)';

  @override
  String get histAnimoTitulo => 'Umore (0 male – 2 bene)';

  @override
  String get histSintomasTitulo => 'Sintomi (0 – 3)';

  @override
  String get histDiasRegistrados => 'Giorni registrati';

  @override
  String get histBrotes => 'Ricadute';

  @override
  String histNSintomas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sintomi',
      one: '1 sintomo',
    );
    return '$_temp0';
  }

  @override
  String get informeTitulo => 'Report per il tuo neurologo';

  @override
  String get informeEligePeriodo => 'Scegli il periodo';

  @override
  String get informeQueIncluir => 'Cosa includere';

  @override
  String get informeIncluira => 'Il report includerà';

  @override
  String get informeResumenPeriodo => 'Riepilogo del periodo';

  @override
  String get tituloSintomas => 'Sintomi';

  @override
  String get mapaDolor => 'Mappa del dolore';

  @override
  String get posiblesBrotes => 'Possibili ricadute';

  @override
  String get caidas => 'Cadute';

  @override
  String get medicacionAdherencia => 'Farmaci e aderenza';

  @override
  String get sueno => 'Sonno';

  @override
  String get fatigaMfis5 => 'Fatica (MFIS-5)';

  @override
  String get discapacidadPdds => 'Disabilità (PDDS)';

  @override
  String get vejigaIntestino => 'Vescica e intestino';

  @override
  String get misPreguntas => 'Le mie domande';

  @override
  String informePreguntasPendientes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count in sospeso, alla fine',
      one: '1 in sospeso, alla fine',
    );
    return '$_temp0';
  }

  @override
  String get informeGenerando => 'Generazione…';

  @override
  String get informeGenerar => 'Genera PDF e condividi';

  @override
  String get informeVacioPeriodo =>
      'Ancora nulla registrato in questo periodo.';

  @override
  String get informeErrorPdf => 'Impossibile generare il PDF.';

  @override
  String get previoDiasCheckin => 'Giorni con un check-in';

  @override
  String get previoAnimoMedio => 'Umore medio';

  @override
  String get previoFatigaMedia => 'Fatica media';

  @override
  String get previoSintomasDistintos => 'Sintomi distinti';

  @override
  String get previoDiasDolor => 'Giorni con dolore';

  @override
  String get previoMedsConToma => 'Farmaci assunti almeno una volta';

  @override
  String get previoNochesSueno => 'Notti di sonno';

  @override
  String get previoDiasVb => 'Giorni con vescica/intestino';

  @override
  String previoDeN(String a, String b) {
    return '$a su $b';
  }

  @override
  String get masDiario => 'Diario';

  @override
  String get masDiarioSub => 'Una nota libera al giorno, come preferisci';

  @override
  String get masSuenoSub => 'Quando vai a letto e ti alzi, e i risvegli';

  @override
  String get masFatigaSub => 'Breve questionario sull\'impatto della fatica';

  @override
  String get masPddsSub => 'Autovalutazione della tua disabilità, da 0 a 8';

  @override
  String get masVbSub => 'Disturbi urinari e intestinali, in modo discreto';

  @override
  String get masCaidasSub =>
      'Annota cadute e inciampi, e se c\'è stata una lesione';

  @override
  String get masDolorSub => 'Segna sulla silhouette dove e quanto fa male';

  @override
  String get masMedicacion => 'Farmaci';

  @override
  String get masMedicacionSub => 'Trattamenti, assunzioni e promemoria';

  @override
  String get masInyeccion => 'Iniezione';

  @override
  String get masInyeccionSub => 'Rotazione del sito di iniezione';

  @override
  String get masCitas => 'Appuntamenti medici';

  @override
  String get masCitasSub => 'Prossime visite, con avviso e calendario';

  @override
  String get masPreguntas => 'Domande per la visita';

  @override
  String get masPreguntasSub =>
      'Annota i dubbi e spuntali quando ti rispondono';

  @override
  String get masEquipo => 'Team di cura';

  @override
  String get masEquipoSub => 'I tuoi contatti, con pulsante per chiamare';

  @override
  String get masUrgencias => 'Scheda per le emergenze';

  @override
  String get masUrgenciasSub => 'L\'essenziale da mostrare al pronto soccorso';

  @override
  String get masAsociaciones => 'Associazioni';

  @override
  String get masAsociacionesSub =>
      'Associazioni SM in Spagna, con chiamata e web';

  @override
  String get masAjustesSub => 'Promemoria, i tuoi dati e informazioni';

  @override
  String get guardar => 'Salva';

  @override
  String get intensidadNo => 'No';

  @override
  String get intensidadLeve => 'Lieve';

  @override
  String get intensidadMod => 'Mod.';

  @override
  String get intensidadInt => 'Int.';

  @override
  String get catNeuroMotor => 'Neurologico e motorio';

  @override
  String get catVision => 'Vista';

  @override
  String get catCognicion => 'Cognizione';

  @override
  String get catHabla => 'Parola e deglutizione';

  @override
  String get catVejigaIntimidad => 'Vescica, intestino e intimità';

  @override
  String get catEnergiaCalor => 'Energia e calore';

  @override
  String get sintHormigueo => 'Formicolio o intorpidimento';

  @override
  String get sintEspasticidad => 'Spasticità o rigidità';

  @override
  String get sintDebilidad => 'Debolezza muscolare';

  @override
  String get sintTemblor => 'Tremore';

  @override
  String get sintCoordinacion => 'Mancanza di coordinazione (atassia)';

  @override
  String get sintEquilibrio => 'Problemi di equilibrio';

  @override
  String get sintVertigo => 'Vertigini o capogiri';

  @override
  String get sintDolor => 'Dolore neuropatico';

  @override
  String get sintAbrazo => 'Abbraccio della SM (oppressione al tronco)';

  @override
  String get sintVisionBorrosa => 'Visione offuscata';

  @override
  String get sintVisionDoble => 'Visione doppia';

  @override
  String get sintNeuritis => 'Dolore o perdita della vista in un occhio';

  @override
  String get sintNiebla => 'Nebbia mentale (concentrazione o memoria)';

  @override
  String get sintHabla => 'Difficoltà a parlare';

  @override
  String get sintTragar => 'Difficoltà a deglutire';

  @override
  String get sintVejiga => 'Problemi di vescica (urgenza o frequenza)';

  @override
  String get sintIntestino => 'Stitichezza o problemi intestinali';

  @override
  String get sintSexual => 'Problemi di intimità o sessuali';

  @override
  String get sintSueno => 'Cattiva qualità del sonno';

  @override
  String get sintCalor => 'Sensibilità al calore';

  @override
  String get broteTitulo => 'Registrare una ricaduta';

  @override
  String get broteDesencadenante => 'C\'è febbre, infezione o caldo/sforzo?';

  @override
  String get broteDesencadenanteSub => 'Fattori scatenanti di pseudo-ricaduta';

  @override
  String get broteMayor24h => 'Dura più di 24 ore?';

  @override
  String get broteSintomaNuevo => 'È un sintomo nuovo o che peggiora?';

  @override
  String get broteNotaLabel => 'Nota (facoltativa)';

  @override
  String get broteNotaHint => 'Quale sintomo, da quando…';

  @override
  String get broteGuardar => 'Salva ricaduta';

  @override
  String get broteCatBrote => 'Possibile ricaduta';

  @override
  String get broteCatPseudobrote => 'Possibile pseudo-ricaduta';

  @override
  String get broteCatVigilar => 'Sotto osservazione';

  @override
  String get broteTituloBrote => 'Compatibile con una ricaduta';

  @override
  String get broteTituloPseudobrote => 'Potrebbe essere una pseudo-ricaduta';

  @override
  String get broteTituloVigilar => 'Ancora presto per saperlo';

  @override
  String get broteConsejoBrote =>
      'Un sintomo nuovo o che peggiora, che dura più di 24 ore e senza un fattore scatenante chiaro (febbre, infezione, caldo…), è compatibile con il quadro di una ricaduta. Contatta presto il tuo neurologo o l\'infermiere di SM.';

  @override
  String get broteConsejoPseudobrote =>
      'Un fattore scatenante come la febbre, un\'infezione (molto spesso urinaria), il caldo o lo sforzo (fenomeno di Uhthoff) può peggiorare i sintomi senza che vi sia un nuovo danno. Correggi la causa: tratta l\'infezione, rinfrescati, idratati e riposa. Importante: avere un fattore scatenante non esclude una vera ricaduta; se il sintomo è intenso, nuovo o non migliora una volta corretta la causa, chiama il tuo team di SM.';

  @override
  String get broteConsejoVigilar =>
      'Annota come evolve. Se un sintomo nuovo o che peggiora dura più di 24 ore senza un fattore scatenante chiaro, trattalo come una possibile ricaduta e chiama il tuo neurologo. Se compare in modo molto improvviso o è grave, non aspettare.';

  @override
  String get broteAviso =>
      'Questa è un\'indicazione, non una diagnosi. In caso di segnali gravi o a comparsa molto improvvisa (perdita della vista, debolezza intensa, difficoltà a parlare, deglutire o camminare, problemi di equilibrio), cerca assistenza medica urgente.';

  @override
  String get pddsTitulo => 'Disabilità (PDDS)';

  @override
  String get pddsEvolucion => 'Andamento (0–8)';

  @override
  String get pddsEvolucionPie =>
      'A numero più alto, maggiore disabilità. Dal più vecchio (a sinistra) al più recente.';

  @override
  String get pddsFabLabel => 'Registra livello';

  @override
  String get pddsTarjetaTitulo => 'Livello di disabilità (PDDS)';

  @override
  String get pddsVacio =>
      'Un\'autovalutazione della tua disabilità in 9 livelli, da 0 (normale) a 8 (allettato). Utile per mostrare l\'andamento al neurologo; non sostituisce la sua valutazione.';

  @override
  String pddsUltimoPie(String fecha) {
    return 'Ultimo: $fecha. A numero più alto, maggiore disabilità.';
  }

  @override
  String get pddsSelectorTitulo => 'Livello PDDS';

  @override
  String get pddsPregunta => 'Quale descrive meglio la tua situazione di oggi?';

  @override
  String get pddsNivel0 => 'Normale';

  @override
  String get pddsNivel1 => 'Disabilità lieve';

  @override
  String get pddsNivel2 => 'Disabilità moderata';

  @override
  String get pddsNivel3 => 'Difficoltà a camminare';

  @override
  String get pddsNivel4 => 'Bastone occasionale';

  @override
  String get pddsNivel5 => 'Bastone costante';

  @override
  String get pddsNivel6 => 'Appoggio su entrambi i lati';

  @override
  String get pddsNivel7 => 'Sedia a rotelle';

  @override
  String get pddsNivel8 => 'Allettato';

  @override
  String get pddsDesc0 =>
      'Nessun sintomo, o solo lievi disturbi (per esempio sensitivi) che non limitano la mia attività.';

  @override
  String get pddsDesc1 =>
      'Ho alcuni sintomi della SM, ma non limitano la mia attività.';

  @override
  String get pddsDesc2 =>
      'I sintomi limitano alcune attività, ma cammino senza problemi.';

  @override
  String get pddsDesc3 =>
      'La SM mi rende difficile camminare, ma non ho ancora bisogno di bastone o appoggio.';

  @override
  String get pddsDesc4 =>
      'Uso un bastone o un appoggio per camminare, soprattutto fuori casa o su lunghe distanze.';

  @override
  String get pddsDesc5 =>
      'Ho bisogno di un bastone o di un appoggio per quasi tutto, anche su brevi distanze.';

  @override
  String get pddsDesc6 =>
      'Ho bisogno di un appoggio su entrambi i lati (due bastoni, stampelle o deambulatore) per camminare.';

  @override
  String get pddsDesc7 =>
      'Mi sposto soprattutto in sedia a rotelle o scooter; faccio solo pochi passi.';

  @override
  String get pddsDesc8 => 'Passo gran parte della giornata a letto.';

  @override
  String get fatigaMfisTitulo => 'Fatica (MFIS-5)';

  @override
  String get mfisEvolucion => 'Andamento (0–20)';

  @override
  String get mfisEvolucionPie =>
      'A numero più alto, maggiore impatto della fatica. Dal più vecchio (a sinistra) al più recente.';

  @override
  String get mfisFabLabel => 'Compila il questionario';

  @override
  String get mfisTarjetaTitulo => 'Impatto della fatica (MFIS-5)';

  @override
  String get mfisVacio =>
      'Un questionario di 5 domande su quanto la fatica ti ha condizionato nelle ultime 4 settimane. Utile per mostrarne l\'andamento al neurologo.';

  @override
  String mfisUltimoPie(String fecha) {
    return 'Ultimo: $fecha. A numero più alto, maggiore impatto.';
  }

  @override
  String get mfisEnunciado =>
      'A causa della tua fatica nelle ultime 4 settimane, con quale frequenza…';

  @override
  String get mfisEscala => '0 = Mai · 4 = Quasi sempre';

  @override
  String mfisTotal(int total) {
    return 'Totale: $total/20';
  }

  @override
  String get mfisItem0 => 'sei stato meno vigile?';

  @override
  String get mfisItem1 =>
      'la tua capacità di fare cose fuori casa è stata limitata?';

  @override
  String get mfisItem2 =>
      'hai fatto fatica a sostenere uno sforzo fisico per periodi prolungati?';

  @override
  String get mfisItem3 =>
      'sei stato meno capace di completare compiti che richiedono sforzo fisico?';

  @override
  String get mfisItem4 => 'hai fatto fatica a concentrarti?';

  @override
  String get mfisResp0 => 'Mai';

  @override
  String get mfisResp1 => 'Raramente';

  @override
  String get mfisResp2 => 'A volte';

  @override
  String get mfisResp3 => 'Spesso';

  @override
  String get mfisResp4 => 'Quasi sempre';

  @override
  String get notaOpcional => 'Nota (facoltativa)';

  @override
  String get eliminar => 'Elimina';

  @override
  String get campoFecha => 'Data';

  @override
  String get caidasTitulo => 'Cadute';

  @override
  String get caidasVacio =>
      'Non hai ancora registrato nessuna caduta. Tocca «Registra caduta» quando accade; tenerne il conto aiuta il neurologo a valutare il rischio.';

  @override
  String get caidasFab => 'Registra caduta';

  @override
  String get caidasResumenTitulo => 'Cadute registrate';

  @override
  String caidasResumenPie(int total) {
    return 'negli ultimi 90 giorni ($total in totale).';
  }

  @override
  String get caidasLesion => 'Lesione';

  @override
  String get caidasEditar => 'Modifica caduta';

  @override
  String get caidasNueva => 'Nuova caduta';

  @override
  String get caidasQuePaso => 'Cosa è successo?';

  @override
  String get caidasSinEspecificar => 'Non specificato';

  @override
  String get caidasHuboLesion => 'C\'è stata una lesione?';

  @override
  String get caidasHuboLesionSub => 'Colpo, ferita, frattura…';

  @override
  String get caidasNotaHint => 'ad es. sotto la doccia, alzandomi dal letto';

  @override
  String get caidaEquilibrio => 'Perdita di equilibrio';

  @override
  String get caidaPierna => 'Cedimento o debolezza di una gamba';

  @override
  String get caidaTropiezo => 'Inciampo in un ostacolo';

  @override
  String get caidaMareo => 'Capogiro o vertigine';

  @override
  String get caidaFatiga => 'Stanchezza o debolezza';

  @override
  String get caidaOtro => 'Altra causa';

  @override
  String get vbTitulo => 'Vescica e intestino';

  @override
  String get vbVejiga => 'Vescica';

  @override
  String get vbIntestino => 'Intestino';

  @override
  String get vbAyuda =>
      'Segna com\'è andata oggi. Il tuo team di SM lo vedrà nel referto se lo includi.';

  @override
  String get vbNotaHint => 'ad es. urgenza, perdite, stitichezza';

  @override
  String get vbEscala0 => 'Nessun disturbo';

  @override
  String get vbEscala1 => 'Lieve';

  @override
  String get vbEscala2 => 'Moderato';

  @override
  String get vbEscala3 => 'Marcato';

  @override
  String get accionLlamar => 'Chiama';

  @override
  String get editar => 'Modifica';

  @override
  String get anadir => 'Aggiungi';

  @override
  String get errAbrirMarcador => 'Impossibile aprire il compositore.';

  @override
  String get errAbrirEnlace => 'Impossibile aprire il link.';

  @override
  String get equipoTitulo => 'Team di cura';

  @override
  String get equipoVacioTitulo => 'Il tuo team, a portata di mano';

  @override
  String get equipoVacioCuerpo =>
      'Tocca «Aggiungi» per tenere a portata di mano il tuo neurologo, l\'infermiere di SM o l\'ospedale, con un pulsante per chiamare.';

  @override
  String get equipoEditar => 'Modifica contatto';

  @override
  String get equipoNuevo => 'Nuovo contatto';

  @override
  String get equipoNombreVacio => 'Scrivi il nome del contatto';

  @override
  String get equipoNombre => 'Nome';

  @override
  String get equipoRol => 'Ruolo (facoltativo)';

  @override
  String get equipoRolHint => 'ad es. Neurologa · Infermiere di SM';

  @override
  String get equipoTelefono => 'Telefono (facoltativo)';

  @override
  String get equipoNotaHint => 'ad es. ospedale, orari, n. di cartella';

  @override
  String get asocTitulo => 'Associazioni';

  @override
  String get asocBuscar => 'Cerca per nome o luogo';

  @override
  String get asocIntro =>
      'Associazioni per la sclerosi multipla in Spagna. Offrono supporto, riabilitazione e informazioni. Fonte: Esclerosis Múltiple España.';

  @override
  String get asocWeb => 'Sito web';

  @override
  String asocVacio(String busqueda) {
    return 'Nessuna associazione corrisponde a «$busqueda».';
  }

  @override
  String get diarioTitulo => 'Diario';

  @override
  String get diarioEscribirHoy => 'Scrivi oggi';

  @override
  String get diarioEditarHoy => 'Modifica oggi';

  @override
  String get diarioVacioTitulo => 'Il tuo diario, a modo tuo';

  @override
  String get diarioVacioCuerpo =>
      'Scrivi com\'è andata la giornata con parole tue: cosa hai notato, come ti ha fatto sentire il farmaco o qualsiasi cosa che non rientra nel check-in. È solo per te.';

  @override
  String get diarioHint => 'Scrivi com\'è andata la giornata…';

  @override
  String get pregTitulo => 'Domande per la visita';

  @override
  String pregPendientes(int n) {
    return 'In sospeso · $n';
  }

  @override
  String get pregResueltas => 'Risolte';

  @override
  String get pregMarcarPendiente => 'Segna come in sospeso';

  @override
  String get pregMarcarResuelta => 'Segna come risolta';

  @override
  String get pregVacioTitulo => 'Tutto ciò che vuoi chiedere';

  @override
  String get pregVacioCuerpo =>
      'Annota qui i dubbi che ti vengono tra una visita e l\'altra e segnali come risolti quando ti rispondono. Così non arrivi alla visita senza di essi.';

  @override
  String get pregEditar => 'Modifica domanda';

  @override
  String get pregNueva => 'Nuova domanda';

  @override
  String get pregVacia => 'Scrivi la domanda';

  @override
  String get pregLabel => 'Domanda';

  @override
  String get pregHint => 'ad es. La stanchezza del pomeriggio è normale?';

  @override
  String get campoNombre => 'Nome';

  @override
  String get medTitulo => 'Farmaci';

  @override
  String get medVacioTitulo => 'Ancora nessun farmaco';

  @override
  String get medVacioCuerpo =>
      'Tocca «Aggiungi» per registrare la tua terapia modificante, gli steroidi o i sintomatici e seguire l\'aderenza.';

  @override
  String get medEditar => 'Modifica farmaco';

  @override
  String get medNuevo => 'Nuovo farmaco';

  @override
  String get medNombreVacio => 'Scrivi il nome del farmaco';

  @override
  String get medTipo => 'Tipo';

  @override
  String get medDosis => 'Dose (facoltativa)';

  @override
  String get medDosisHint => 'ad es. 20 mg';

  @override
  String get medPauta => 'Posologia (facoltativa)';

  @override
  String get medPautaHint => 'ad es. 1 al giorno · iniezione settimanale';

  @override
  String get medTipoTme => 'DMT';

  @override
  String get medTipoEsteroide => 'Steroide';

  @override
  String get medTipoSintomatico => 'Sintomatico';

  @override
  String get citasTitulo => 'Appuntamenti medici';

  @override
  String get citasSinCalendario => 'Nessuna app calendario trovata.';

  @override
  String get citasProximas => 'In arrivo';

  @override
  String get citasPasadas => 'Passati';

  @override
  String get citasAlCalendario => 'Aggiungi al calendario';

  @override
  String get citasVacioTitulo => 'I tuoi prossimi appuntamenti';

  @override
  String get citasVacioCuerpo =>
      'Tocca «Aggiungi» per annotare una visita e ricevere un avviso il giorno prima. Poi puoi aggiungerla al calendario con un tocco.';

  @override
  String get citasEditar => 'Modifica appuntamento';

  @override
  String get citasNueva => 'Nuovo appuntamento';

  @override
  String get citasTituloVacio => 'Scrivi di cosa si tratta l\'appuntamento';

  @override
  String get citasPara => 'Per cosa';

  @override
  String get citasParaHint => 'ad es. Neurologia · Risonanza · Riabilitazione';

  @override
  String get citasLugar => 'Luogo (facoltativo)';

  @override
  String get citasLugarHint => 'ad es. Ospedale · studio 3';

  @override
  String get citasNotaHint => 'ad es. portare i referti, venire a digiuno';

  @override
  String citasAvisoTitulo(String titulo) {
    return 'Appuntamento: $titulo';
  }

  @override
  String get suenoTitulo => 'Sonno';

  @override
  String get suenoAMano => 'Manuale';

  @override
  String get suenoEstaNoche => 'Stanotte';

  @override
  String get suenoMeAcoste => 'Sono andato a letto';

  @override
  String get suenoMeLevante => 'Mi sono alzato';

  @override
  String suenoHasDormido(String dur) {
    return 'Hai dormito $dur';
  }

  @override
  String get suenoVoyDormir => 'Vado a dormire';

  @override
  String get suenoMeLevanto => 'Mi alzo';

  @override
  String get suenoDespertares => 'Risvegli';

  @override
  String get suenoUnoMenos => 'Uno in meno';

  @override
  String get suenoUnoMas => 'Uno in più';

  @override
  String get suenoEditarHoras => 'Modifica gli orari a mano';

  @override
  String get suenoHorasDormidas => 'Ore dormite';

  @override
  String suenoNNoches(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notti',
      one: '1 notte',
    );
    return '$_temp0';
  }

  @override
  String suenoMediaPie(String dur) {
    return 'Media $dur · dalla notte più vecchia (sinistra) a oggi (destra)';
  }

  @override
  String suenoAcosteALas(String hora) {
    return 'Sono andato a letto alle $hora';
  }

  @override
  String get suenoSinHoras => 'Senza orari';

  @override
  String suenoNDespertares(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n risvegli',
      one: '1 risveglio',
    );
    return '$_temp0';
  }

  @override
  String get suenoEditorTitulo => 'Orari del sonno';

  @override
  String get suenoNocheDel => 'Notte del';

  @override
  String get suenoDiaSiguiente => 'del giorno dopo';

  @override
  String suenoDormirias(String dur) {
    return 'Dormiresti $dur';
  }

  @override
  String get calBueno => 'Buon riposo';

  @override
  String get calAceptable => 'Riposo accettabile';

  @override
  String get calJusto => 'Riposo appena sufficiente';

  @override
  String get calMalo => 'Cattivo riposo';

  @override
  String get aMano => 'Manuale';

  @override
  String get inyTitulo => 'Iniezione';

  @override
  String inyRegistrada(String sitio) {
    return 'Iniezione registrata: $sitio';
  }

  @override
  String get inyZonas => 'Zone';

  @override
  String get inySugerida => 'Prossima zona suggerita';

  @override
  String get inySugeridaPie => 'Quella che non usi da più tempo.';

  @override
  String get inyRegistrarHoy => 'Registra oggi qui';

  @override
  String inyUltimaVez(String x) {
    return 'Ultima volta: $x';
  }

  @override
  String get inyRegistrar => 'Registra';

  @override
  String get inyEditar => 'Modifica iniezione';

  @override
  String get inyNueva => 'Nuova iniezione';

  @override
  String get inyZona => 'Zona';

  @override
  String get inyNotaHint => 'ad es. fastidio, arrossamento';

  @override
  String get inyNunca => 'mai';

  @override
  String get inyHoy => 'oggi';

  @override
  String get inyAyer => 'ieri';

  @override
  String inyHaceDias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n giorni fa',
      one: '1 giorno fa',
    );
    return '$_temp0';
  }

  @override
  String get inyMusloIzq => 'Coscia sinistra';

  @override
  String get inyMusloDer => 'Coscia destra';

  @override
  String get inyAbdomenIzq => 'Addome sinistro';

  @override
  String get inyAbdomenDer => 'Addome destro';

  @override
  String get inyBrazoIzq => 'Braccio sinistro';

  @override
  String get inyBrazoDer => 'Braccio destro';

  @override
  String get inyGluteoIzq => 'Gluteo sinistro';

  @override
  String get inyGluteoDer => 'Gluteo destro';

  @override
  String get campoTelefono => 'Telefono';

  @override
  String get urgTitulo => 'Scheda d\'emergenza';

  @override
  String get urgPdfError => 'Impossibile generare il PDF.';

  @override
  String get urgAyuda =>
      'Mostrala al pronto soccorso o condividila in PDF per stamparla. Sono i dati che fornisci tu; non sostituiscono la tua cartella clinica.';

  @override
  String get urgGenerando => 'Generazione…';

  @override
  String get urgCompartir => 'Condividi PDF';

  @override
  String get urgVacioTitulo => 'Non hai ancora compilato la scheda';

  @override
  String get urgVacioCuerpo =>
      'Annota la tua diagnosi, allergie, gruppo sanguigno, avvisi e un contatto. La terapia viene presa solo dai tuoi farmaci.';

  @override
  String get urgRellenar => 'Compila';

  @override
  String get urgSubcabecera => 'Persona con sclerosi multipla (SM)';

  @override
  String get urgAvisos => 'Avvisi importanti';

  @override
  String get urgDiagnostico => 'Diagnosi';

  @override
  String get urgGrupo => 'Gruppo sanguigno';

  @override
  String get urgAlergias => 'Allergie';

  @override
  String get urgTratamiento => 'Terapia attuale';

  @override
  String get urgContacto => 'Contatto d\'emergenza';

  @override
  String get urgEmDefault => 'Sclerosi multipla';

  @override
  String get urgDiagLabel => 'Diagnosi / tipo di SM';

  @override
  String get urgDiagHint => 'ad es. SM recidivante-remittente';

  @override
  String get urgAlergiasHint => 'farmaci, lattice… o «nessuna nota»';

  @override
  String get urgAvisosHint => 'ad es. in terapia immunosoppressiva';

  @override
  String get urgDelEquipo => 'Dal team';

  @override
  String get urgSinContactos => 'Non hai contatti nel tuo team.';

  @override
  String get dolorTitulo => 'Mappa del dolore';

  @override
  String get dolorElegirDia => 'Scegli il giorno';

  @override
  String dolorDia(String fecha) {
    return 'Giorno: $fecha';
  }

  @override
  String dolorDiaHoy(String fecha) {
    return 'Giorno: $fecha (oggi)';
  }

  @override
  String dolorInstruccion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zone segnate',
      one: '1 zona segnata',
    );
    return 'Tocca una zona per segnare il dolore; ogni tocco aumenta l\'intensità e torna a zero. $_temp0.';
  }

  @override
  String get dolorFrente => 'Fronte';

  @override
  String get dolorEspalda => 'Schiena';

  @override
  String get dolorDiasConDolor => 'Giorni con dolore';

  @override
  String dolorNZonas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zone',
      one: '1 zona',
    );
    return '$_temp0';
  }

  @override
  String get escDolor0 => 'Nessun dolore';

  @override
  String get escDolor1 => 'Lieve';

  @override
  String get escDolor2 => 'Moderato';

  @override
  String get escDolor3 => 'Intenso';

  @override
  String get zdCabeza => 'Testa';

  @override
  String get zdCuello => 'Collo';

  @override
  String get zdHombroIzq => 'Spalla sinistra';

  @override
  String get zdHombroDer => 'Spalla destra';

  @override
  String get zdPecho => 'Petto';

  @override
  String get zdBrazoIzq => 'Braccio sinistro';

  @override
  String get zdBrazoDer => 'Braccio destro';

  @override
  String get zdAbdomen => 'Addome';

  @override
  String get zdManoIzq => 'Mano sinistra';

  @override
  String get zdManoDer => 'Mano destra';

  @override
  String get zdMusloIzq => 'Coscia sinistra';

  @override
  String get zdMusloDer => 'Coscia destra';

  @override
  String get zdRodillaIzq => 'Ginocchio sinistro';

  @override
  String get zdRodillaDer => 'Ginocchio destro';

  @override
  String get zdPiernaIzq => 'Gamba sinistra';

  @override
  String get zdPiernaDer => 'Gamba destra';

  @override
  String get zdPieIzq => 'Piede sinistro';

  @override
  String get zdPieDer => 'Piede destro';

  @override
  String get zdNuca => 'Nuca';

  @override
  String get zdEspaldaAlta => 'Schiena alta';

  @override
  String get zdEspaldaMedia => 'Schiena media';

  @override
  String get zdLumbar => 'Zona lombare';

  @override
  String get zdGluteoIzq => 'Gluteo sinistro';

  @override
  String get zdGluteoDer => 'Gluteo destro';

  @override
  String get zdGemeloIzq => 'Polpaccio sinistro';

  @override
  String get zdGemeloDer => 'Polpaccio destro';

  @override
  String get pdfSinDatos => 'nessun dato';

  @override
  String get pdfInfDocTitulo => 'Diario EM — Referto per la neurologia';

  @override
  String pdfInfSubject(Object desde, Object hasta) {
    return 'Riepilogo del periodo dal $desde al $hasta';
  }

  @override
  String pdfInfPie(Object pagina, Object total) {
    return 'Generato dal titolare con Diario EM · Pagina $pagina di $total';
  }

  @override
  String get pdfInfEncTitulo => 'Referto per la neurologia';

  @override
  String pdfInfPeriodo(Object desde, Object hasta, Object n) {
    return 'Periodo dal $desde al $hasta ($n giorni)';
  }

  @override
  String pdfInfGenerado(Object fecha) {
    return 'Generato il $fecha';
  }

  @override
  String get pdfInfSinRegistros => 'Nessun dato nel periodo.';

  @override
  String get pdfInfAviso =>
      'Questi dati sono registrati dalla persona stessa per seguire il proprio quotidiano; non sono una diagnosi e non sostituiscono la valutazione medica. Servono ad accompagnare la visita con il team di SM.';

  @override
  String get pdfInfResumen => 'Riepilogo del periodo';

  @override
  String pdfInfDiasCheckin(Object a, Object b) {
    return 'Giorni con check-in: $a di $b';
  }

  @override
  String pdfInfAnimoMedio(Object x) {
    return 'Umore medio: $x';
  }

  @override
  String pdfInfFatigaMedia(Object x) {
    return 'Fatica media: $x';
  }

  @override
  String pdfInfMedia(Object etq, Object max, Object v) {
    return '$v di $max ($etq)';
  }

  @override
  String get pdfInfSintomas => 'Sintomi';

  @override
  String get pdfInfColSintoma => 'Sintomo';

  @override
  String get pdfInfColDias => 'Giorni';

  @override
  String get pdfInfColIntensidad => 'Intensità media (su 3)';

  @override
  String pdfInfDolorDias(Object n) {
    return 'Giorni con dolore registrato: $n';
  }

  @override
  String get pdfInfColZona => 'Zona';

  @override
  String get pdfInfBrotes => 'Possibili ricadute registrate';

  @override
  String get pdfInfColFecha => 'Data';

  @override
  String get pdfInfColTriaje => 'Triage';

  @override
  String get pdfInfColDetalles => 'Dettagli';

  @override
  String get pdfInfBrDesencadenante => 'con fattore scatenante (febbre/caldo…)';

  @override
  String get pdfInfBr24h => 'più di 24 h';

  @override
  String get pdfInfBrNuevo => 'sintomo nuovo o peggiorato';

  @override
  String pdfInfCaidasReg(Object total) {
    return 'Cadute registrate: $total';
  }

  @override
  String pdfInfCaidasEnDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias giorni distinti',
      one: '1 giorno distinto',
    );
    return ' in $_temp0';
  }

  @override
  String pdfInfCaidasLesion(Object n) {
    return 'Con lesione: $n';
  }

  @override
  String get pdfInfAdherencia => 'Farmaci e aderenza';

  @override
  String get pdfInfColMed => 'Farmaco';

  @override
  String get pdfInfColTipo => 'Tipo';

  @override
  String get pdfInfColDiasToma => 'Giorni di assunzione';

  @override
  String pdfInfAdhDias(Object a, Object b) {
    return '$a di $b';
  }

  @override
  String pdfInfSuenoNoches(Object n) {
    return 'Notti registrate: $n';
  }

  @override
  String pdfInfSuenoDuracion(Object x) {
    return 'Durata media: $x';
  }

  @override
  String pdfInfSuenoDespertares(Object x) {
    return 'Risvegli medi per notte: $x';
  }

  @override
  String pdfInfSuenoValoracion(Object etq) {
    return 'Valutazione media: $etq';
  }

  @override
  String pdfInfFatUltimo(Object n) {
    return 'Ultimo risultato: $n di 20';
  }

  @override
  String pdfInfFecha(Object fecha) {
    return ' ($fecha)';
  }

  @override
  String pdfInfFatCuestionarios(Object n) {
    return 'Questionari nel periodo: $n';
  }

  @override
  String get pdfInfFatNota =>
      'A punteggio più alto, maggiore impatto della fatica (0–20).';

  @override
  String get pdfInfPddsTitulo => 'Disabilità (PDDS, autovalutazione)';

  @override
  String pdfInfPddsUltimo(Object etq, Object n) {
    return 'Ultimo livello: $n di 8 — $etq';
  }

  @override
  String pdfInfPddsRegistros(Object n) {
    return 'Registrazioni nel periodo: $n';
  }

  @override
  String get pdfInfPddsNota =>
      'Scala di autovalutazione (0 normale … 8 allettato); indicativa, non sostituisce l\'EDSS della visita.';

  @override
  String pdfInfVbDias(Object n) {
    return 'Giorni registrati: $n';
  }

  @override
  String pdfInfVbSin(Object nombre) {
    return '$nombre: nessun disturbo registrato';
  }

  @override
  String pdfInfVbCon(String nombre, int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias giorni',
      one: '1 giorno',
    );
    return '$nombre: disturbi in $_temp0';
  }

  @override
  String pdfInfVbMedia(Object media) {
    return ', intensità media $media su 3';
  }

  @override
  String get pdfUrgDocTitulo => 'Diario EM — Scheda d\'emergenza';

  @override
  String get pdfUrgDocSubject => 'Scheda d\'emergenza (sclerosi multipla)';

  @override
  String get pdfUrgPie =>
      'Dati forniti dalla persona stessa con Diario EM. Non sostituiscono la cartella clinica; verificarli con il team medico appena possibile.';

  @override
  String pdfUrgActualizada(Object fecha) {
    return 'Aggiornata il $fecha';
  }
}
