// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHoy => 'Today';

  @override
  String get navHistorial => 'History';

  @override
  String get navInforme => 'Report';

  @override
  String get navMas => 'More';

  @override
  String get ajustesIdioma => 'Language';

  @override
  String get ajustesIdiomaAuto => 'Automatic (system)';

  @override
  String get checkinGuardado => 'Today\'s check-in saved';

  @override
  String get hoyComoEstas => 'How are you today?';

  @override
  String get hoyTodoAnotado => 'All done for today';

  @override
  String get hoyCheckinTitulo => 'Your check-in for today';

  @override
  String get hoyCheckinSubtitulo => 'Mood, fatigue and a note. One tap.';

  @override
  String get hoyHacerCheckin => 'Do the check-in';

  @override
  String get hoyEditarCheckin => 'Edit today\'s check-in';

  @override
  String get hoySintomasTitulo => 'Today\'s symptoms';

  @override
  String get hoyTocaRegistrar => 'Tap to log';

  @override
  String hoySintomasRegistrados(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logged',
      one: '1 logged',
    );
    return '$_temp0';
  }

  @override
  String get hoyBroteTitulo => 'Log a relapse';

  @override
  String get hoyBroteSubtitulo => 'A new symptom or one getting worse?';

  @override
  String get hoyRachaEmpieza => 'Start your streak today';

  @override
  String hoyRacha(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-day streak',
      one: '1-day streak',
    );
    return '$_temp0';
  }

  @override
  String get hoyPatronesTitulo => 'Your patterns';

  @override
  String hoyPatronesProgreso(int dias, int min) {
    return 'You have $dias of $min days with a check-in. Keep logging and possible relationships will appear here (for example, between heat and your fatigue).';
  }

  @override
  String hoyPatronesSinRelaciones(int dias) {
    return 'With your $dias logged days, there are no clear relationships in your data yet.';
  }

  @override
  String hoyPatronesSegun(String fuerza, int n) {
    return '$fuerza relationship, based on $n days.';
  }

  @override
  String get hoyRelacionFuerte => 'Strong';

  @override
  String get hoyRelacionModerada => 'Moderate';

  @override
  String get hoyPatronesAviso =>
      'These are possible relationships in your data, not causes. Discuss them with your neurologist.';

  @override
  String get ajustesTitulo => 'Settings';

  @override
  String get ajustesRecordatorio => 'Reminder';

  @override
  String get recordatorioDiario => 'Daily medication reminder';

  @override
  String get recordatorioSub => 'One notification a day, on the device';

  @override
  String get hora => 'Time';

  @override
  String get ajustesAvisoPermiso =>
      'Enable the app\'s notifications in your phone settings to use the reminder.';

  @override
  String get ajustesApariencia => 'Appearance';

  @override
  String get ajustesTema => 'Theme';

  @override
  String get temaClaro => 'Light';

  @override
  String get temaAuto => 'Auto';

  @override
  String get temaOscuro => 'Dark';

  @override
  String get tamanoTexto => 'Text size';

  @override
  String get escalaNormal => 'Normal';

  @override
  String get escalaGrande => 'Large';

  @override
  String get escalaMuyGrande => 'Very large';

  @override
  String get ajustesTusDatos => 'Your data';

  @override
  String get borrarMisDatos => 'Delete all my data';

  @override
  String get noSePuedeDeshacer => 'This can\'t be undone';

  @override
  String get borrarTitulo => 'Delete all your data?';

  @override
  String get borrarCuerpo =>
      'Your check-ins, symptoms, relapses, medication and contacts will be deleted from this device. This can\'t be undone.';

  @override
  String get cancelar => 'Cancel';

  @override
  String get borrarTodo => 'Delete all';

  @override
  String get borradoHecho => 'All your data has been deleted';

  @override
  String get ajustesCopia => 'Backup';

  @override
  String get exportarCopia => 'Export backup';

  @override
  String get exportarSub => 'Save your data to a file';

  @override
  String get restaurarCopia => 'Restore backup';

  @override
  String get restaurarSub => 'Replace your data with a file\'s';

  @override
  String get copiaNota =>
      'Since everything is stored only on this phone, export now and then so you don\'t lose your history if you change phones.';

  @override
  String get backupShareSubject => 'Diario EM backup';

  @override
  String get backupErrorCrear => 'The backup couldn\'t be created.';

  @override
  String get backupErrorLeer => 'The file couldn\'t be read.';

  @override
  String get restaurarTitulo => 'Restore this backup?';

  @override
  String get restaurarCuerpo =>
      'Your current data will be replaced with the backup\'s. This can\'t be undone.';

  @override
  String get restaurarBoton => 'Restore';

  @override
  String get backupRestaurada => 'Backup restored.';

  @override
  String get backupErrorRestaurar => 'The backup couldn\'t be restored.';

  @override
  String get avisoNoAbrirEnlace => 'The link couldn\'t be opened.';

  @override
  String get ajustesApoyar => 'Support';

  @override
  String get apoyarTitulo => 'Support the development';

  @override
  String get apoyarCuerpo =>
      'Diario EM is free and will stay free. If it helps you and you feel like it, you can buy a coffee to support its development. It\'s entirely optional and unlocks nothing.';

  @override
  String get apoyarBoton => 'Buy a coffee';

  @override
  String get ajustesAcercaDe => 'About';

  @override
  String acercaVersion(String version) {
    return 'Diario EM · version $version';
  }

  @override
  String get acercaLocal =>
      'Everything you log is stored only on this device: no account, no server and nothing sent to the internet. If you uninstall the app or clear its data, it\'s gone.';

  @override
  String get acercaNoMedico => 'Not a medical device.';

  @override
  String get acercaDescripcion =>
      'Diario EM is a journal to track your day to day and take it to your appointment; it is not a diagnosis and does not replace your medical team.';

  @override
  String get acercaPrivacidad => 'Privacy policy';

  @override
  String get animoMal => 'Bad';

  @override
  String get animoRegular => 'Fair';

  @override
  String get animoBien => 'Good';

  @override
  String get fatigaNada => 'None';

  @override
  String get fatigaPoca => 'Low';

  @override
  String get fatigaMedia => 'Medium';

  @override
  String get fatigaMucha => 'High';

  @override
  String get calorNada => 'None';

  @override
  String get calorAlgo => 'Some';

  @override
  String get calorBastante => 'Quite a bit';

  @override
  String get calorMucho => 'A lot';

  @override
  String get etqFatiga => 'Fatigue';

  @override
  String get etqCalor => 'Heat';

  @override
  String get rango30 => '30 days';

  @override
  String get rango90 => '90 days';

  @override
  String get rango6meses => '6 months';

  @override
  String get rango1ano => '1 year';

  @override
  String get rangoTodo => 'All';

  @override
  String get histVacioTitulo => 'Nothing to show yet';

  @override
  String get histVacioCuerpo =>
      'Do your check-in for a few days and you\'ll see your trends here.';

  @override
  String get histTendencias => 'Trends';

  @override
  String get histFatigaTitulo => 'Fatigue (0 none – 3 high)';

  @override
  String get histAnimoTitulo => 'Mood (0 bad – 2 good)';

  @override
  String get histSintomasTitulo => 'Symptoms (0 – 3)';

  @override
  String get histDiasRegistrados => 'Logged days';

  @override
  String get histBrotes => 'Relapses';

  @override
  String histNSintomas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count symptoms',
      one: '1 symptom',
    );
    return '$_temp0';
  }

  @override
  String get informeTitulo => 'Report for your neurologist';

  @override
  String get informeEligePeriodo => 'Choose the period';

  @override
  String get informeQueIncluir => 'What to include';

  @override
  String get informeIncluira => 'The report will include';

  @override
  String get informeResumenPeriodo => 'Period summary';

  @override
  String get tituloSintomas => 'Symptoms';

  @override
  String get mapaDolor => 'Pain map';

  @override
  String get posiblesBrotes => 'Possible relapses';

  @override
  String get caidas => 'Falls';

  @override
  String get medicacionAdherencia => 'Medication and adherence';

  @override
  String get sueno => 'Sleep';

  @override
  String get fatigaMfis5 => 'Fatigue (MFIS-5)';

  @override
  String get discapacidadPdds => 'Disability (PDDS)';

  @override
  String get vejigaIntestino => 'Bladder and bowel';

  @override
  String get misPreguntas => 'My questions';

  @override
  String informePreguntasPendientes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending, at the end',
      one: '1 pending, at the end',
    );
    return '$_temp0';
  }

  @override
  String get informeGenerando => 'Generating…';

  @override
  String get informeGenerar => 'Generate PDF and share';

  @override
  String get informeVacioPeriodo => 'Nothing logged in this period yet.';

  @override
  String get informeErrorPdf => 'The PDF couldn\'t be generated.';

  @override
  String get previoDiasCheckin => 'Days with a check-in';

  @override
  String get previoAnimoMedio => 'Average mood';

  @override
  String get previoFatigaMedia => 'Average fatigue';

  @override
  String get previoSintomasDistintos => 'Distinct symptoms';

  @override
  String get previoDiasDolor => 'Days with pain';

  @override
  String get previoMedsConToma => 'Medications taken at least once';

  @override
  String get previoNochesSueno => 'Nights of sleep';

  @override
  String get previoDiasVb => 'Days with bladder/bowel';

  @override
  String previoDeN(String a, String b) {
    return '$a of $b';
  }

  @override
  String get masDiario => 'Journal';

  @override
  String get masDiarioSub => 'A free note each day, your way';

  @override
  String get masSuenoSub => 'When you go to bed and get up, and awakenings';

  @override
  String get masFatigaSub => 'Short questionnaire on the impact of fatigue';

  @override
  String get masPddsSub => 'Self-assessment of your disability, 0 to 8';

  @override
  String get masVbSub => 'Urinary and bowel issues, discreetly';

  @override
  String get masCaidasSub => 'Log falls and stumbles, and any injury';

  @override
  String get masDolorSub =>
      'Mark on the silhouette where and how much it hurts';

  @override
  String get masMedicacion => 'Medication';

  @override
  String get masMedicacionSub => 'Treatments, doses and reminder';

  @override
  String get masInyeccion => 'Injection';

  @override
  String get masInyeccionSub => 'Injection site rotation';

  @override
  String get masCitas => 'Medical appointments';

  @override
  String get masCitasSub => 'Upcoming visits, with reminder and calendar';

  @override
  String get masPreguntas => 'Questions for your appointment';

  @override
  String get masPreguntasSub =>
      'Jot down questions and tick them when answered';

  @override
  String get masEquipo => 'Care team';

  @override
  String get masEquipoSub => 'Your contacts, with a call button';

  @override
  String get masUrgencias => 'Emergency card';

  @override
  String get masUrgenciasSub => 'The essentials to show in the ER';

  @override
  String get masAsociaciones => 'Associations';

  @override
  String get masAsociacionesSub =>
      'MS associations in Spain, with call and web';

  @override
  String get masAjustesSub => 'Reminder, your data and about';

  @override
  String get guardar => 'Save';

  @override
  String get intensidadNo => 'No';

  @override
  String get intensidadLeve => 'Mild';

  @override
  String get intensidadMod => 'Mod.';

  @override
  String get intensidadInt => 'Sev.';

  @override
  String get catNeuroMotor => 'Neurological and motor';

  @override
  String get catVision => 'Vision';

  @override
  String get catCognicion => 'Cognition';

  @override
  String get catHabla => 'Speech and swallowing';

  @override
  String get catVejigaIntimidad => 'Bladder, bowel and intimacy';

  @override
  String get catEnergiaCalor => 'Energy and heat';

  @override
  String get sintHormigueo => 'Tingling or numbness';

  @override
  String get sintEspasticidad => 'Spasticity or stiffness';

  @override
  String get sintDebilidad => 'Muscle weakness';

  @override
  String get sintTemblor => 'Tremor';

  @override
  String get sintCoordinacion => 'Lack of coordination (ataxia)';

  @override
  String get sintEquilibrio => 'Balance problems';

  @override
  String get sintVertigo => 'Vertigo or dizziness';

  @override
  String get sintDolor => 'Neuropathic pain';

  @override
  String get sintAbrazo => 'MS hug (trunk tightness)';

  @override
  String get sintVisionBorrosa => 'Blurred vision';

  @override
  String get sintVisionDoble => 'Double vision';

  @override
  String get sintNeuritis => 'Pain or vision loss in one eye';

  @override
  String get sintNiebla => 'Brain fog (concentration or memory)';

  @override
  String get sintHabla => 'Difficulty speaking';

  @override
  String get sintTragar => 'Difficulty swallowing';

  @override
  String get sintVejiga => 'Bladder problems (urgency or frequency)';

  @override
  String get sintIntestino => 'Constipation or bowel problems';

  @override
  String get sintSexual => 'Intimacy or sexual problems';

  @override
  String get sintSueno => 'Poor sleep quality';

  @override
  String get sintCalor => 'Heat sensitivity';

  @override
  String get broteTitulo => 'Log a relapse';

  @override
  String get broteDesencadenante => 'Any fever, infection or heat/exercise?';

  @override
  String get broteDesencadenanteSub => 'Pseudo-relapse triggers';

  @override
  String get broteMayor24h => 'Has it lasted more than 24 hours?';

  @override
  String get broteSintomaNuevo => 'Is it a new or worsening symptom?';

  @override
  String get broteNotaLabel => 'Note (optional)';

  @override
  String get broteNotaHint => 'Which symptom, since when…';

  @override
  String get broteGuardar => 'Save relapse';

  @override
  String get broteCatBrote => 'Possible relapse';

  @override
  String get broteCatPseudobrote => 'Possible pseudo-relapse';

  @override
  String get broteCatVigilar => 'Keeping an eye on it';

  @override
  String get broteTituloBrote => 'Looks like a relapse';

  @override
  String get broteTituloPseudobrote => 'It could be a pseudo-relapse';

  @override
  String get broteTituloVigilar => 'Too soon to tell';

  @override
  String get broteConsejoBrote =>
      'A new or worsening symptom, lasting more than 24 hours and with no clear trigger (fever, infection, heat…), fits the pattern of a relapse. Get in touch soon with your neurologist or MS nurse.';

  @override
  String get broteConsejoPseudobrote =>
      'A trigger such as fever, an infection (very often a urinary one), heat or exercise (Uhthoff\'s phenomenon) can worsen your symptoms without any new damage. Address the cause: treat the infection, cool down, hydrate and rest. Important: having a trigger doesn\'t rule out a real relapse; if the symptom is severe, new, or doesn\'t improve once the cause is corrected, call your MS team.';

  @override
  String get broteConsejoVigilar =>
      'Note how it develops. If a new or worsening symptom lasts more than 24 hours with no clear trigger, treat it as a possible relapse and call your neurologist. If it comes on very suddenly or is severe, don\'t wait.';

  @override
  String get broteAviso =>
      'This is guidance, not a diagnosis. If you notice severe or very sudden signs (loss of vision, intense weakness, difficulty speaking, swallowing or walking, balance problems), seek urgent medical care.';

  @override
  String get pddsTitulo => 'Disability (PDDS)';

  @override
  String get pddsEvolucion => 'Trend (0–8)';

  @override
  String get pddsEvolucionPie =>
      'The higher the number, the greater the disability. From oldest (left) to most recent.';

  @override
  String get pddsFabLabel => 'Log level';

  @override
  String get pddsTarjetaTitulo => 'Disability level (PDDS)';

  @override
  String get pddsVacio =>
      'A self-assessment of your disability in 9 levels, from 0 (normal) to 8 (bedridden). Useful for showing its trend to your neurologist; it doesn\'t replace their assessment.';

  @override
  String pddsUltimoPie(String fecha) {
    return 'Latest: $fecha. The higher the number, the greater the disability.';
  }

  @override
  String get pddsSelectorTitulo => 'PDDS level';

  @override
  String get pddsPregunta => 'Which one best describes your situation today?';

  @override
  String get pddsNivel0 => 'Normal';

  @override
  String get pddsNivel1 => 'Mild disability';

  @override
  String get pddsNivel2 => 'Moderate disability';

  @override
  String get pddsNivel3 => 'Difficulty walking';

  @override
  String get pddsNivel4 => 'Occasional cane';

  @override
  String get pddsNivel5 => 'Constant cane';

  @override
  String get pddsNivel6 => 'Support on both sides';

  @override
  String get pddsNivel7 => 'Wheelchair';

  @override
  String get pddsNivel8 => 'Bedridden';

  @override
  String get pddsDesc0 =>
      'No symptoms, or only mild complaints (for example, sensory) that don\'t limit my activity.';

  @override
  String get pddsDesc1 =>
      'I have some MS symptoms, but they don\'t limit my activity.';

  @override
  String get pddsDesc2 =>
      'Symptoms limit some activities, but I walk without any problem.';

  @override
  String get pddsDesc3 =>
      'MS makes walking harder for me, but I don\'t need a cane or support yet.';

  @override
  String get pddsDesc4 =>
      'I use a cane or support to walk, mainly away from home or over long distances.';

  @override
  String get pddsDesc5 =>
      'I need a cane or support for almost everything, including short distances.';

  @override
  String get pddsDesc6 =>
      'I need support on both sides (two canes, crutches or a walker) to walk.';

  @override
  String get pddsDesc7 =>
      'I get around mostly in a wheelchair or scooter; I only take a few steps.';

  @override
  String get pddsDesc8 => 'I spend most of the day in bed.';

  @override
  String get fatigaMfisTitulo => 'Fatigue (MFIS-5)';

  @override
  String get mfisEvolucion => 'Trend (0–20)';

  @override
  String get mfisEvolucionPie =>
      'The higher the number, the greater the impact of fatigue. From oldest (left) to most recent.';

  @override
  String get mfisFabLabel => 'Take questionnaire';

  @override
  String get mfisTarjetaTitulo => 'Impact of fatigue (MFIS-5)';

  @override
  String get mfisVacio =>
      'A 5-question questionnaire on how fatigue has affected you over the last 4 weeks. Useful for showing its trend to your neurologist.';

  @override
  String mfisUltimoPie(String fecha) {
    return 'Latest: $fecha. The higher the number, the greater the impact.';
  }

  @override
  String get mfisEnunciado =>
      'Because of your fatigue during the last 4 weeks, how often…';

  @override
  String get mfisEscala => '0 = Never · 4 = Almost always';

  @override
  String mfisTotal(int total) {
    return 'Total: $total/20';
  }

  @override
  String get mfisItem0 => 'have you been less alert?';

  @override
  String get mfisItem1 =>
      'has your ability to do things away from home been limited?';

  @override
  String get mfisItem2 =>
      'have you had trouble sustaining physical effort for long periods?';

  @override
  String get mfisItem3 =>
      'have you been less able to complete tasks that require physical effort?';

  @override
  String get mfisItem4 => 'have you had trouble concentrating?';

  @override
  String get mfisResp0 => 'Never';

  @override
  String get mfisResp1 => 'Rarely';

  @override
  String get mfisResp2 => 'Sometimes';

  @override
  String get mfisResp3 => 'Often';

  @override
  String get mfisResp4 => 'Almost always';

  @override
  String get notaOpcional => 'Note (optional)';

  @override
  String get eliminar => 'Delete';

  @override
  String get campoFecha => 'Date';

  @override
  String get caidasTitulo => 'Falls';

  @override
  String get caidasVacio =>
      'You haven\'t logged any falls yet. Tap “Log fall” when one happens; keeping count helps your neurologist assess the risk.';

  @override
  String get caidasFab => 'Log fall';

  @override
  String get caidasResumenTitulo => 'Falls logged';

  @override
  String caidasResumenPie(int total) {
    return 'in the last 90 days ($total in total).';
  }

  @override
  String get caidasLesion => 'Injury';

  @override
  String get caidasEditar => 'Edit fall';

  @override
  String get caidasNueva => 'New fall';

  @override
  String get caidasQuePaso => 'What happened?';

  @override
  String get caidasSinEspecificar => 'Unspecified';

  @override
  String get caidasHuboLesion => 'Was there an injury?';

  @override
  String get caidasHuboLesionSub => 'Bruise, cut, fracture…';

  @override
  String get caidasNotaHint => 'e.g. in the shower, getting out of bed';

  @override
  String get caidaEquilibrio => 'Loss of balance';

  @override
  String get caidaPierna => 'Leg giving way or weakness';

  @override
  String get caidaTropiezo => 'Tripped over an obstacle';

  @override
  String get caidaMareo => 'Dizziness or vertigo';

  @override
  String get caidaFatiga => 'Tiredness or weakness';

  @override
  String get caidaOtro => 'Other cause';

  @override
  String get vbTitulo => 'Bladder and bowel';

  @override
  String get vbVejiga => 'Bladder';

  @override
  String get vbIntestino => 'Bowel';

  @override
  String get vbAyuda =>
      'Mark how they\'ve been today. Your MS team will see it in the report if you include it.';

  @override
  String get vbNotaHint => 'e.g. urgency, leaks, constipation';

  @override
  String get vbEscala0 => 'No problems';

  @override
  String get vbEscala1 => 'Mild';

  @override
  String get vbEscala2 => 'Moderate';

  @override
  String get vbEscala3 => 'Marked';

  @override
  String get accionLlamar => 'Call';

  @override
  String get editar => 'Edit';

  @override
  String get anadir => 'Add';

  @override
  String get errAbrirMarcador => 'Couldn\'t open the dialer.';

  @override
  String get errAbrirEnlace => 'Couldn\'t open the link.';

  @override
  String get equipoTitulo => 'Care team';

  @override
  String get equipoVacioTitulo => 'Your team, close at hand';

  @override
  String get equipoVacioCuerpo =>
      'Tap “Add” to keep your neurologist, MS nurse or hospital close at hand, with a call button.';

  @override
  String get equipoEditar => 'Edit contact';

  @override
  String get equipoNuevo => 'New contact';

  @override
  String get equipoNombreVacio => 'Enter the contact\'s name';

  @override
  String get equipoNombre => 'Name';

  @override
  String get equipoRol => 'Role (optional)';

  @override
  String get equipoRolHint => 'e.g. Neurologist · MS nurse';

  @override
  String get equipoTelefono => 'Phone (optional)';

  @override
  String get equipoNotaHint => 'e.g. hospital, hours, record no.';

  @override
  String get asocTitulo => 'Associations';

  @override
  String get asocBuscar => 'Search by name or place';

  @override
  String get asocIntro =>
      'Multiple sclerosis associations in Spain. They offer support, rehabilitation and information. Source: Esclerosis Múltiple España.';

  @override
  String get asocWeb => 'Website';

  @override
  String asocVacio(String busqueda) {
    return 'No association matches “$busqueda”.';
  }

  @override
  String get diarioTitulo => 'Journal';

  @override
  String get diarioEscribirHoy => 'Write today';

  @override
  String get diarioEditarHoy => 'Edit today';

  @override
  String get diarioVacioTitulo => 'Your journal, your way';

  @override
  String get diarioVacioCuerpo =>
      'Write how your day went in your own words: what you noticed, how the medication felt, or anything that doesn\'t fit in the check-in. It\'s just for you.';

  @override
  String get diarioHint => 'Write how your day went…';

  @override
  String get pregTitulo => 'Questions for your appointment';

  @override
  String pregPendientes(int n) {
    return 'Pending · $n';
  }

  @override
  String get pregResueltas => 'Answered';

  @override
  String get pregMarcarPendiente => 'Mark as pending';

  @override
  String get pregMarcarResuelta => 'Mark as answered';

  @override
  String get pregVacioTitulo => 'Whatever you want to ask';

  @override
  String get pregVacioCuerpo =>
      'Jot down the questions that come up between visits and mark them as answered once they\'re addressed. That way you don\'t arrive at the appointment without them.';

  @override
  String get pregEditar => 'Edit question';

  @override
  String get pregNueva => 'New question';

  @override
  String get pregVacia => 'Write the question';

  @override
  String get pregLabel => 'Question';

  @override
  String get pregHint => 'e.g. Is the afternoon tiredness normal?';

  @override
  String get campoNombre => 'Name';

  @override
  String get medTitulo => 'Medication';

  @override
  String get medVacioTitulo => 'No medications yet';

  @override
  String get medVacioCuerpo =>
      'Tap “Add” to record your DMT, steroids or symptomatic drugs and track adherence.';

  @override
  String get medEditar => 'Edit medication';

  @override
  String get medNuevo => 'New medication';

  @override
  String get medNombreVacio => 'Enter the medication name';

  @override
  String get medTipo => 'Type';

  @override
  String get medDosis => 'Dose (optional)';

  @override
  String get medDosisHint => 'e.g. 20 mg';

  @override
  String get medPauta => 'Schedule (optional)';

  @override
  String get medPautaHint => 'e.g. once a day · weekly injection';

  @override
  String get medTipoTme => 'DMT';

  @override
  String get medTipoEsteroide => 'Steroid';

  @override
  String get medTipoSintomatico => 'Symptomatic';

  @override
  String get citasTitulo => 'Medical appointments';

  @override
  String get citasSinCalendario => 'No calendar app was found.';

  @override
  String get citasProximas => 'Upcoming';

  @override
  String get citasPasadas => 'Past';

  @override
  String get citasAlCalendario => 'Add to calendar';

  @override
  String get citasVacioTitulo => 'Your upcoming appointments';

  @override
  String get citasVacioCuerpo =>
      'Tap “Add” to note a visit and get a reminder the day before. You can then add it to your calendar with one tap.';

  @override
  String get citasEditar => 'Edit appointment';

  @override
  String get citasNueva => 'New appointment';

  @override
  String get citasTituloVacio => 'Write what the appointment is for';

  @override
  String get citasPara => 'What for';

  @override
  String get citasParaHint => 'e.g. Neurology · MRI · Rehabilitation';

  @override
  String get citasLugar => 'Place (optional)';

  @override
  String get citasLugarHint => 'e.g. Hospital · room 3';

  @override
  String get citasNotaHint => 'e.g. bring reports, come fasting';

  @override
  String citasAvisoTitulo(String titulo) {
    return 'Appointment: $titulo';
  }

  @override
  String get suenoTitulo => 'Sleep';

  @override
  String get suenoAMano => 'Manual';

  @override
  String get suenoEstaNoche => 'Tonight';

  @override
  String get suenoMeAcoste => 'I went to bed';

  @override
  String get suenoMeLevante => 'I got up';

  @override
  String suenoHasDormido(String dur) {
    return 'You slept $dur';
  }

  @override
  String get suenoVoyDormir => 'I\'m going to sleep';

  @override
  String get suenoMeLevanto => 'I\'m getting up';

  @override
  String get suenoDespertares => 'Awakenings';

  @override
  String get suenoUnoMenos => 'One fewer';

  @override
  String get suenoUnoMas => 'One more';

  @override
  String get suenoEditarHoras => 'Edit times manually';

  @override
  String get suenoHorasDormidas => 'Hours slept';

  @override
  String suenoNNoches(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String suenoMediaPie(String dur) {
    return 'Average $dur · from the oldest night (left) to today (right)';
  }

  @override
  String suenoAcosteALas(String hora) {
    return 'I went to bed at $hora';
  }

  @override
  String get suenoSinHoras => 'No times';

  @override
  String suenoNDespertares(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n awakenings',
      one: '1 awakening',
    );
    return '$_temp0';
  }

  @override
  String get suenoEditorTitulo => 'Sleep times';

  @override
  String get suenoNocheDel => 'Night of';

  @override
  String get suenoDiaSiguiente => 'the next day';

  @override
  String suenoDormirias(String dur) {
    return 'You\'d sleep $dur';
  }

  @override
  String get calBueno => 'Good rest';

  @override
  String get calAceptable => 'Acceptable rest';

  @override
  String get calJusto => 'Just enough rest';

  @override
  String get calMalo => 'Poor rest';

  @override
  String get aMano => 'Manual';

  @override
  String get inyTitulo => 'Injection';

  @override
  String inyRegistrada(String sitio) {
    return 'Injection logged: $sitio';
  }

  @override
  String get inyZonas => 'Sites';

  @override
  String get inySugerida => 'Next suggested site';

  @override
  String get inySugeridaPie => 'The one you\'ve gone longest without using.';

  @override
  String get inyRegistrarHoy => 'Log today here';

  @override
  String inyUltimaVez(String x) {
    return 'Last time: $x';
  }

  @override
  String get inyRegistrar => 'Log';

  @override
  String get inyEditar => 'Edit injection';

  @override
  String get inyNueva => 'New injection';

  @override
  String get inyZona => 'Site';

  @override
  String get inyNotaHint => 'e.g. soreness, redness';

  @override
  String get inyNunca => 'never';

  @override
  String get inyHoy => 'today';

  @override
  String get inyAyer => 'yesterday';

  @override
  String inyHaceDias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get inyMusloIzq => 'Left thigh';

  @override
  String get inyMusloDer => 'Right thigh';

  @override
  String get inyAbdomenIzq => 'Left abdomen';

  @override
  String get inyAbdomenDer => 'Right abdomen';

  @override
  String get inyBrazoIzq => 'Left arm';

  @override
  String get inyBrazoDer => 'Right arm';

  @override
  String get inyGluteoIzq => 'Left buttock';

  @override
  String get inyGluteoDer => 'Right buttock';

  @override
  String get campoTelefono => 'Phone';

  @override
  String get urgTitulo => 'Emergency card';

  @override
  String get urgPdfError => 'Couldn\'t generate the PDF.';

  @override
  String get urgAyuda =>
      'Show it at the ER or share it as a PDF to print. It\'s the information you provide; it doesn\'t replace your medical record.';

  @override
  String get urgGenerando => 'Generating…';

  @override
  String get urgCompartir => 'Share PDF';

  @override
  String get urgVacioTitulo => 'You haven\'t filled in the card yet';

  @override
  String get urgVacioCuerpo =>
      'Note your diagnosis, allergies, blood type, alerts and a contact. Treatment is taken only from your medication.';

  @override
  String get urgRellenar => 'Fill in';

  @override
  String get urgSubcabecera => 'Person with multiple sclerosis (MS)';

  @override
  String get urgAvisos => 'Important alerts';

  @override
  String get urgDiagnostico => 'Diagnosis';

  @override
  String get urgGrupo => 'Blood type';

  @override
  String get urgAlergias => 'Allergies';

  @override
  String get urgTratamiento => 'Current treatment';

  @override
  String get urgContacto => 'Emergency contact';

  @override
  String get urgEmDefault => 'Multiple sclerosis';

  @override
  String get urgDiagLabel => 'Diagnosis / type of MS';

  @override
  String get urgDiagHint => 'e.g. relapsing-remitting MS';

  @override
  String get urgAlergiasHint => 'medications, latex… or “none known”';

  @override
  String get urgAvisosHint => 'e.g. on immunosuppressant treatment';

  @override
  String get urgDelEquipo => 'From team';

  @override
  String get urgSinContactos => 'You have no contacts in your team.';

  @override
  String get dolorTitulo => 'Pain map';

  @override
  String get dolorElegirDia => 'Choose day';

  @override
  String dolorDia(String fecha) {
    return 'Day: $fecha';
  }

  @override
  String dolorDiaHoy(String fecha) {
    return 'Day: $fecha (today)';
  }

  @override
  String dolorInstruccion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zones marked',
      one: '1 zone marked',
    );
    return 'Tap a zone to mark pain; each tap raises the intensity and cycles back to zero. $_temp0.';
  }

  @override
  String get dolorFrente => 'Front';

  @override
  String get dolorEspalda => 'Back';

  @override
  String get dolorDiasConDolor => 'Days with pain';

  @override
  String dolorNZonas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zones',
      one: '1 zone',
    );
    return '$_temp0';
  }

  @override
  String get escDolor0 => 'No pain';

  @override
  String get escDolor1 => 'Mild';

  @override
  String get escDolor2 => 'Moderate';

  @override
  String get escDolor3 => 'Severe';

  @override
  String get zdCabeza => 'Head';

  @override
  String get zdCuello => 'Neck';

  @override
  String get zdHombroIzq => 'Left shoulder';

  @override
  String get zdHombroDer => 'Right shoulder';

  @override
  String get zdPecho => 'Chest';

  @override
  String get zdBrazoIzq => 'Left arm';

  @override
  String get zdBrazoDer => 'Right arm';

  @override
  String get zdAbdomen => 'Abdomen';

  @override
  String get zdManoIzq => 'Left hand';

  @override
  String get zdManoDer => 'Right hand';

  @override
  String get zdMusloIzq => 'Left thigh';

  @override
  String get zdMusloDer => 'Right thigh';

  @override
  String get zdRodillaIzq => 'Left knee';

  @override
  String get zdRodillaDer => 'Right knee';

  @override
  String get zdPiernaIzq => 'Left leg';

  @override
  String get zdPiernaDer => 'Right leg';

  @override
  String get zdPieIzq => 'Left foot';

  @override
  String get zdPieDer => 'Right foot';

  @override
  String get zdNuca => 'Nape';

  @override
  String get zdEspaldaAlta => 'Upper back';

  @override
  String get zdEspaldaMedia => 'Mid back';

  @override
  String get zdLumbar => 'Lower back';

  @override
  String get zdGluteoIzq => 'Left buttock';

  @override
  String get zdGluteoDer => 'Right buttock';

  @override
  String get zdGemeloIzq => 'Left calf';

  @override
  String get zdGemeloDer => 'Right calf';

  @override
  String get pdfSinDatos => 'no data';

  @override
  String get pdfInfDocTitulo => 'Diario EM — Report for neurology';

  @override
  String pdfInfSubject(Object desde, Object hasta) {
    return 'Summary of the period $desde to $hasta';
  }

  @override
  String pdfInfPie(Object pagina, Object total) {
    return 'Generated by the holder with Diario EM · Page $pagina of $total';
  }

  @override
  String get pdfInfEncTitulo => 'Report for neurology';

  @override
  String pdfInfPeriodo(Object desde, Object hasta, Object n) {
    return 'Period from $desde to $hasta ($n days)';
  }

  @override
  String pdfInfGenerado(Object fecha) {
    return 'Generated on $fecha';
  }

  @override
  String get pdfInfSinRegistros => 'No records in the period.';

  @override
  String get pdfInfAviso =>
      'This information is recorded by the person themselves to follow their day-to-day; it is not a diagnosis and does not replace medical assessment. It is meant to support the appointment with the MS team.';

  @override
  String get pdfInfResumen => 'Period summary';

  @override
  String pdfInfDiasCheckin(Object a, Object b) {
    return 'Days with check-in: $a of $b';
  }

  @override
  String pdfInfAnimoMedio(Object x) {
    return 'Average mood: $x';
  }

  @override
  String pdfInfFatigaMedia(Object x) {
    return 'Average fatigue: $x';
  }

  @override
  String pdfInfMedia(Object etq, Object max, Object v) {
    return '$v of $max ($etq)';
  }

  @override
  String get pdfInfSintomas => 'Symptoms';

  @override
  String get pdfInfColSintoma => 'Symptom';

  @override
  String get pdfInfColDias => 'Days';

  @override
  String get pdfInfColIntensidad => 'Average intensity (of 3)';

  @override
  String pdfInfDolorDias(Object n) {
    return 'Days with recorded pain: $n';
  }

  @override
  String get pdfInfColZona => 'Zone';

  @override
  String get pdfInfBrotes => 'Possible relapses recorded';

  @override
  String get pdfInfColFecha => 'Date';

  @override
  String get pdfInfColTriaje => 'Triage';

  @override
  String get pdfInfColDetalles => 'Details';

  @override
  String get pdfInfBrDesencadenante => 'with a trigger (fever/heat…)';

  @override
  String get pdfInfBr24h => 'more than 24 h';

  @override
  String get pdfInfBrNuevo => 'new or worse symptom';

  @override
  String pdfInfCaidasReg(Object total) {
    return 'Falls recorded: $total';
  }

  @override
  String pdfInfCaidasEnDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias separate days',
      one: '1 separate day',
    );
    return ' on $_temp0';
  }

  @override
  String pdfInfCaidasLesion(Object n) {
    return 'With injury: $n';
  }

  @override
  String get pdfInfAdherencia => 'Medication and adherence';

  @override
  String get pdfInfColMed => 'Medication';

  @override
  String get pdfInfColTipo => 'Type';

  @override
  String get pdfInfColDiasToma => 'Days taken';

  @override
  String pdfInfAdhDias(Object a, Object b) {
    return '$a of $b';
  }

  @override
  String pdfInfSuenoNoches(Object n) {
    return 'Nights recorded: $n';
  }

  @override
  String pdfInfSuenoDuracion(Object x) {
    return 'Average duration: $x';
  }

  @override
  String pdfInfSuenoDespertares(Object x) {
    return 'Average awakenings per night: $x';
  }

  @override
  String pdfInfSuenoValoracion(Object etq) {
    return 'Average rating: $etq';
  }

  @override
  String pdfInfFatUltimo(Object n) {
    return 'Latest result: $n of 20';
  }

  @override
  String pdfInfFecha(Object fecha) {
    return ' ($fecha)';
  }

  @override
  String pdfInfFatCuestionarios(Object n) {
    return 'Questionnaires in the period: $n';
  }

  @override
  String get pdfInfFatNota =>
      'The higher the score, the greater the impact of fatigue (0–20).';

  @override
  String get pdfInfPddsTitulo => 'Disability (PDDS, self-assessment)';

  @override
  String pdfInfPddsUltimo(Object etq, Object n) {
    return 'Latest level: $n of 8 — $etq';
  }

  @override
  String pdfInfPddsRegistros(Object n) {
    return 'Records in the period: $n';
  }

  @override
  String get pdfInfPddsNota =>
      'Self-assessment scale (0 normal … 8 bedridden); indicative, it doesn\'t replace the EDSS from the appointment.';

  @override
  String pdfInfVbDias(Object n) {
    return 'Days recorded: $n';
  }

  @override
  String pdfInfVbSin(Object nombre) {
    return '$nombre: no problems recorded';
  }

  @override
  String pdfInfVbCon(String nombre, int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias days',
      one: '1 day',
    );
    return '$nombre: problems on $_temp0';
  }

  @override
  String pdfInfVbMedia(Object media) {
    return ', average intensity $media of 3';
  }

  @override
  String get pdfUrgDocTitulo => 'Diario EM — Emergency card';

  @override
  String get pdfUrgDocSubject => 'Emergency card (multiple sclerosis)';

  @override
  String get pdfUrgPie =>
      'Information provided by the person themselves with Diario EM. It does not replace the medical record; please verify it with the medical team when possible.';

  @override
  String pdfUrgActualizada(Object fecha) {
    return 'Updated on $fecha';
  }
}
