// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get navHoy => 'Aujourd\'hui';

  @override
  String get navHistorial => 'Historique';

  @override
  String get navInforme => 'Rapport';

  @override
  String get navMas => 'Plus';

  @override
  String get ajustesIdioma => 'Langue';

  @override
  String get ajustesIdiomaAuto => 'Automatique (système)';

  @override
  String get checkinGuardado => 'Bilan du jour enregistré';

  @override
  String get hoyComoEstas => 'Comment allez-vous aujourd\'hui ?';

  @override
  String get hoyTodoAnotado => 'Tout est noté pour aujourd\'hui';

  @override
  String get hoyCheckinTitulo => 'Votre bilan du jour';

  @override
  String get hoyCheckinSubtitulo => 'Humeur, fatigue et une note. Un geste.';

  @override
  String get hoyHacerCheckin => 'Faire le bilan';

  @override
  String get hoyEditarCheckin => 'Modifier le bilan du jour';

  @override
  String get hoySintomasTitulo => 'Symptômes du jour';

  @override
  String get hoyTocaRegistrar => 'Appuyez pour enregistrer';

  @override
  String hoySintomasRegistrados(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrés',
      one: '1 enregistré',
    );
    return '$_temp0';
  }

  @override
  String get hoyBroteTitulo => 'Signaler une poussée';

  @override
  String get hoyBroteSubtitulo => 'Un symptôme nouveau ou qui s\'aggrave ?';

  @override
  String get hoyRachaEmpieza => 'Commencez votre série aujourd\'hui';

  @override
  String hoyRacha(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Série de $count jours',
      one: 'Série de 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get hoyPatronesTitulo => 'Vos tendances';

  @override
  String hoyPatronesProgreso(int dias, int min) {
    return 'Vous avez $dias jours sur $min avec un bilan. Continuez à enregistrer et vous verrez ici de possibles relations (par exemple, entre la chaleur et votre fatigue).';
  }

  @override
  String hoyPatronesSinRelaciones(int dias) {
    return 'Avec vos $dias jours enregistrés, il n\'y a pas encore de relations claires dans vos données.';
  }

  @override
  String hoyPatronesSegun(String fuerza, int n) {
    return 'Relation $fuerza, d\'après $n jours.';
  }

  @override
  String get hoyRelacionFuerte => 'forte';

  @override
  String get hoyRelacionModerada => 'modérée';

  @override
  String get hoyPatronesAviso =>
      'Ce sont de possibles relations dans vos données, pas des causes. Parlez-en à votre neurologue.';

  @override
  String get ajustesTitulo => 'Paramètres';

  @override
  String get ajustesRecordatorio => 'Rappel';

  @override
  String get recordatorioDiario => 'Rappel quotidien de médication';

  @override
  String get recordatorioSub => 'Une notification par jour, sur l\'appareil';

  @override
  String get hora => 'Heure';

  @override
  String get ajustesAvisoPermiso =>
      'Activez les notifications de l\'application dans les réglages du téléphone pour utiliser le rappel.';

  @override
  String get ajustesApariencia => 'Apparence';

  @override
  String get ajustesTema => 'Thème';

  @override
  String get temaClaro => 'Clair';

  @override
  String get temaAuto => 'Auto';

  @override
  String get temaOscuro => 'Sombre';

  @override
  String get tamanoTexto => 'Taille du texte';

  @override
  String get escalaNormal => 'Normal';

  @override
  String get escalaGrande => 'Grand';

  @override
  String get escalaMuyGrande => 'Très grand';

  @override
  String get ajustesTusDatos => 'Vos données';

  @override
  String get borrarMisDatos => 'Supprimer toutes mes données';

  @override
  String get noSePuedeDeshacer => 'Action irréversible';

  @override
  String get borrarTitulo => 'Supprimer toutes vos données ?';

  @override
  String get borrarCuerpo =>
      'Vos bilans, symptômes, poussées, médication et contacts seront supprimés de cet appareil. Action irréversible.';

  @override
  String get cancelar => 'Annuler';

  @override
  String get borrarTodo => 'Tout supprimer';

  @override
  String get borradoHecho => 'Toutes vos données ont été supprimées';

  @override
  String get ajustesCopia => 'Sauvegarde';

  @override
  String get exportarCopia => 'Exporter la sauvegarde';

  @override
  String get exportarSub => 'Enregistrez vos données dans un fichier';

  @override
  String get restaurarCopia => 'Restaurer une sauvegarde';

  @override
  String get restaurarSub => 'Remplacez vos données par celles d\'un fichier';

  @override
  String get copiaNota =>
      'Comme tout est stocké uniquement sur ce téléphone, exportez de temps en temps pour ne pas perdre votre historique si vous changez de téléphone.';

  @override
  String get backupShareSubject => 'Sauvegarde de Diario EM';

  @override
  String get backupErrorCrear => 'Impossible de créer la sauvegarde.';

  @override
  String get backupErrorLeer => 'Impossible de lire le fichier.';

  @override
  String get restaurarTitulo => 'Restaurer cette sauvegarde ?';

  @override
  String get restaurarCuerpo =>
      'Vos données actuelles seront remplacées par celles de la sauvegarde. Action irréversible.';

  @override
  String get restaurarBoton => 'Restaurer';

  @override
  String get backupRestaurada => 'Sauvegarde restaurée.';

  @override
  String get backupErrorRestaurar => 'Impossible de restaurer la sauvegarde.';

  @override
  String get avisoNoAbrirEnlace => 'Impossible d\'ouvrir le lien.';

  @override
  String get ajustesApoyar => 'Soutenir';

  @override
  String get apoyarTitulo => 'Soutenez le développement';

  @override
  String get apoyarCuerpo =>
      'Diario EM est gratuit et le restera. Si l\'application vous aide et que vous le souhaitez, vous pouvez offrir un café pour soutenir son développement. C\'est entièrement facultatif et ne débloque rien.';

  @override
  String get apoyarBoton => 'Offrir un café';

  @override
  String get ajustesAcercaDe => 'À propos';

  @override
  String acercaVersion(String version) {
    return 'Diario EM · version $version';
  }

  @override
  String get acercaLocal =>
      'Tout ce que vous enregistrez est stocké uniquement sur cet appareil : sans compte, sans serveur et sans rien envoyer sur internet. Si vous désinstallez l\'application ou effacez ses données, elles sont perdues.';

  @override
  String get acercaNoMedico => 'Ce n\'est pas un dispositif médical.';

  @override
  String get acercaDescripcion =>
      'Diario EM est un journal pour suivre votre quotidien et l\'apporter en consultation ; ce n\'est pas un diagnostic et il ne remplace pas votre équipe médicale.';

  @override
  String get acercaPrivacidad => 'Politique de confidentialité';

  @override
  String get animoMal => 'Mauvais';

  @override
  String get animoRegular => 'Moyen';

  @override
  String get animoBien => 'Bon';

  @override
  String get fatigaNada => 'Aucune';

  @override
  String get fatigaPoca => 'Faible';

  @override
  String get fatigaMedia => 'Moyenne';

  @override
  String get fatigaMucha => 'Forte';

  @override
  String get calorNada => 'Aucune';

  @override
  String get calorAlgo => 'Un peu';

  @override
  String get calorBastante => 'Assez';

  @override
  String get calorMucho => 'Beaucoup';

  @override
  String get etqFatiga => 'Fatigue';

  @override
  String get etqCalor => 'Chaleur';

  @override
  String get rango30 => '30 jours';

  @override
  String get rango90 => '90 jours';

  @override
  String get rango6meses => '6 mois';

  @override
  String get rango1ano => '1 an';

  @override
  String get rangoTodo => 'Tout';

  @override
  String get histVacioTitulo => 'Rien à afficher pour l\'instant';

  @override
  String get histVacioCuerpo =>
      'Faites votre bilan pendant quelques jours et vous verrez ici votre évolution.';

  @override
  String get histTendencias => 'Tendances';

  @override
  String get histFatigaTitulo => 'Fatigue (0 aucune – 3 forte)';

  @override
  String get histAnimoTitulo => 'Humeur (0 mauvais – 2 bon)';

  @override
  String get histSintomasTitulo => 'Symptômes (0 – 3)';

  @override
  String get histDiasRegistrados => 'Jours enregistrés';

  @override
  String get histBrotes => 'Poussées';

  @override
  String histNSintomas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count symptômes',
      one: '1 symptôme',
    );
    return '$_temp0';
  }

  @override
  String get informeTitulo => 'Rapport pour votre neurologue';

  @override
  String get informeEligePeriodo => 'Choisissez la période';

  @override
  String get informeQueIncluir => 'Que inclure';

  @override
  String get informeIncluira => 'Le rapport inclura';

  @override
  String get informeResumenPeriodo => 'Résumé de la période';

  @override
  String get tituloSintomas => 'Symptômes';

  @override
  String get mapaDolor => 'Carte de la douleur';

  @override
  String get posiblesBrotes => 'Poussées possibles';

  @override
  String get caidas => 'Chutes';

  @override
  String get medicacionAdherencia => 'Médication et observance';

  @override
  String get sueno => 'Sommeil';

  @override
  String get fatigaMfis5 => 'Fatigue (MFIS-5)';

  @override
  String get discapacidadPdds => 'Handicap (PDDS)';

  @override
  String get vejigaIntestino => 'Vessie et intestin';

  @override
  String get misPreguntas => 'Mes questions';

  @override
  String informePreguntasPendientes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count en attente, à la fin',
      one: '1 en attente, à la fin',
    );
    return '$_temp0';
  }

  @override
  String get informeGenerando => 'Génération…';

  @override
  String get informeGenerar => 'Générer le PDF et partager';

  @override
  String get informeVacioPeriodo =>
      'Rien d\'enregistré sur cette période pour l\'instant.';

  @override
  String get informeErrorPdf => 'Impossible de générer le PDF.';

  @override
  String get previoDiasCheckin => 'Jours avec un bilan';

  @override
  String get previoAnimoMedio => 'Humeur moyenne';

  @override
  String get previoFatigaMedia => 'Fatigue moyenne';

  @override
  String get previoSintomasDistintos => 'Symptômes distincts';

  @override
  String get previoDiasDolor => 'Jours avec douleur';

  @override
  String get previoMedsConToma => 'Médicaments pris au moins une fois';

  @override
  String get previoNochesSueno => 'Nuits de sommeil';

  @override
  String get previoDiasVb => 'Jours avec vessie/intestin';

  @override
  String previoDeN(String a, String b) {
    return '$a sur $b';
  }

  @override
  String get masDiario => 'Journal';

  @override
  String get masDiarioSub => 'Une note libre par jour, à votre guise';

  @override
  String get masSuenoSub =>
      'Quand vous vous couchez et vous levez, et les réveils';

  @override
  String get masFatigaSub => 'Court questionnaire sur l\'impact de la fatigue';

  @override
  String get masPddsSub => 'Auto-évaluation de votre handicap, de 0 à 8';

  @override
  String get masVbSub =>
      'Troubles urinaires et intestinaux, en toute discrétion';

  @override
  String get masCaidasSub =>
      'Notez chutes et faux pas, et s\'il y a eu blessure';

  @override
  String get masDolorSub =>
      'Marquez sur la silhouette où et combien ça fait mal';

  @override
  String get masMedicacion => 'Médication';

  @override
  String get masMedicacionSub => 'Traitements, prises et rappel';

  @override
  String get masInyeccion => 'Injection';

  @override
  String get masInyeccionSub => 'Rotation du site d\'injection';

  @override
  String get masCitas => 'Rendez-vous médicaux';

  @override
  String get masCitasSub => 'Prochaines visites, avec rappel et calendrier';

  @override
  String get masPreguntas => 'Questions pour la consultation';

  @override
  String get masPreguntasSub =>
      'Notez vos questions et cochez-les quand on y répond';

  @override
  String get masEquipo => 'Équipe de soins';

  @override
  String get masEquipoSub => 'Vos contacts, avec bouton d\'appel';

  @override
  String get masUrgencias => 'Carte d\'urgence';

  @override
  String get masUrgenciasSub => 'L\'essentiel à montrer aux urgences';

  @override
  String get masAsociaciones => 'Associations';

  @override
  String get masAsociacionesSub =>
      'Associations SEP en Espagne, avec appel et web';

  @override
  String get masAjustesSub => 'Rappel, vos données et à propos';

  @override
  String get guardar => 'Enregistrer';

  @override
  String get intensidadNo => 'Non';

  @override
  String get intensidadLeve => 'Léger';

  @override
  String get intensidadMod => 'Mod.';

  @override
  String get intensidadInt => 'Int.';

  @override
  String get catNeuroMotor => 'Neurologique et moteur';

  @override
  String get catVision => 'Vision';

  @override
  String get catCognicion => 'Cognition';

  @override
  String get catHabla => 'Parole et déglutition';

  @override
  String get catVejigaIntimidad => 'Vessie, intestin et intimité';

  @override
  String get catEnergiaCalor => 'Énergie et chaleur';

  @override
  String get sintHormigueo => 'Fourmillements ou engourdissement';

  @override
  String get sintEspasticidad => 'Spasticité ou raideur';

  @override
  String get sintDebilidad => 'Faiblesse musculaire';

  @override
  String get sintTemblor => 'Tremblement';

  @override
  String get sintCoordinacion => 'Manque de coordination (ataxie)';

  @override
  String get sintEquilibrio => 'Troubles de l\'équilibre';

  @override
  String get sintVertigo => 'Vertige ou étourdissement';

  @override
  String get sintDolor => 'Douleur neuropathique';

  @override
  String get sintAbrazo => 'Étreinte de la SEP (oppression du tronc)';

  @override
  String get sintVisionBorrosa => 'Vision floue';

  @override
  String get sintVisionDoble => 'Vision double';

  @override
  String get sintNeuritis => 'Douleur ou perte de vision d\'un œil';

  @override
  String get sintNiebla => 'Brouillard mental (concentration ou mémoire)';

  @override
  String get sintHabla => 'Difficulté à parler';

  @override
  String get sintTragar => 'Difficulté à avaler';

  @override
  String get sintVejiga => 'Problèmes de vessie (urgence ou fréquence)';

  @override
  String get sintIntestino => 'Constipation ou problèmes intestinaux';

  @override
  String get sintSexual => 'Problèmes d\'intimité ou sexuels';

  @override
  String get sintSueno => 'Mauvaise qualité de sommeil';

  @override
  String get sintCalor => 'Sensibilité à la chaleur';

  @override
  String get broteTitulo => 'Signaler une poussée';

  @override
  String get broteDesencadenante => 'Fièvre, infection ou chaleur/effort ?';

  @override
  String get broteDesencadenanteSub => 'Facteurs de pseudo-poussée';

  @override
  String get broteMayor24h => 'Cela dure-t-il plus de 24 heures ?';

  @override
  String get broteSintomaNuevo =>
      'Est-ce un symptôme nouveau ou qui s\'aggrave ?';

  @override
  String get broteNotaLabel => 'Note (facultatif)';

  @override
  String get broteNotaHint => 'Quel symptôme, depuis quand…';

  @override
  String get broteGuardar => 'Enregistrer la poussée';

  @override
  String get broteCatBrote => 'Poussée possible';

  @override
  String get broteCatPseudobrote => 'Pseudo-poussée possible';

  @override
  String get broteCatVigilar => 'Sous surveillance';

  @override
  String get broteTituloBrote => 'Cela ressemble à une poussée';

  @override
  String get broteTituloPseudobrote => 'Ce pourrait être une pseudo-poussée';

  @override
  String get broteTituloVigilar => 'Trop tôt pour le dire';

  @override
  String get broteConsejoBrote =>
      'Un symptôme nouveau ou qui s\'aggrave, durant plus de 24 heures et sans facteur déclenchant clair (fièvre, infection, chaleur…), correspond au profil d\'une poussée. Contactez rapidement votre neurologue ou l\'infirmier(ère) SEP.';

  @override
  String get broteConsejoPseudobrote =>
      'Un facteur comme la fièvre, une infection (très souvent urinaire), la chaleur ou l\'effort (phénomène d\'Uhthoff) peut aggraver vos symptômes sans nouvelle lésion. Corrigez la cause : traitez l\'infection, rafraîchissez-vous, hydratez-vous et reposez-vous. Important : un facteur déclenchant n\'exclut pas une vraie poussée ; si le symptôme est intense, nouveau ou ne s\'améliore pas une fois la cause corrigée, appelez votre équipe SEP.';

  @override
  String get broteConsejoVigilar =>
      'Notez son évolution. Si un symptôme nouveau ou qui s\'aggrave dure plus de 24 heures sans facteur déclenchant clair, traitez-le comme une poussée possible et appelez votre neurologue. S\'il apparaît très brutalement ou est grave, n\'attendez pas.';

  @override
  String get broteAviso =>
      'Ceci est une orientation, pas un diagnostic. En cas de signes graves ou d\'apparition très brutale (perte de vision, faiblesse intense, difficulté à parler, à avaler ou à marcher, troubles de l\'équilibre), consultez en urgence.';

  @override
  String get pddsTitulo => 'Handicap (PDDS)';

  @override
  String get pddsEvolucion => 'Évolution (0–8)';

  @override
  String get pddsEvolucionPie =>
      'Plus le nombre est élevé, plus le handicap est important. Du plus ancien (à gauche) au plus récent.';

  @override
  String get pddsFabLabel => 'Enregistrer le niveau';

  @override
  String get pddsTarjetaTitulo => 'Niveau de handicap (PDDS)';

  @override
  String get pddsVacio =>
      'Une auto-évaluation de votre handicap en 9 niveaux, de 0 (normal) à 8 (alité). Utile pour montrer son évolution à votre neurologue ; elle ne remplace pas son évaluation.';

  @override
  String pddsUltimoPie(String fecha) {
    return 'Dernier : $fecha. Plus le nombre est élevé, plus le handicap est important.';
  }

  @override
  String get pddsSelectorTitulo => 'Niveau PDDS';

  @override
  String get pddsPregunta =>
      'Lequel décrit le mieux votre situation aujourd\'hui ?';

  @override
  String get pddsNivel0 => 'Normal';

  @override
  String get pddsNivel1 => 'Handicap léger';

  @override
  String get pddsNivel2 => 'Handicap modéré';

  @override
  String get pddsNivel3 => 'Difficulté à marcher';

  @override
  String get pddsNivel4 => 'Canne occasionnelle';

  @override
  String get pddsNivel5 => 'Canne permanente';

  @override
  String get pddsNivel6 => 'Appui des deux côtés';

  @override
  String get pddsNivel7 => 'Fauteuil roulant';

  @override
  String get pddsNivel8 => 'Alité';

  @override
  String get pddsDesc0 =>
      'Aucun symptôme, ou seulement de légères gênes (par exemple sensitives) qui ne limitent pas mon activité.';

  @override
  String get pddsDesc1 =>
      'J\'ai quelques symptômes de la SEP, mais ils ne limitent pas mon activité.';

  @override
  String get pddsDesc2 =>
      'Les symptômes limitent certaines activités, mais je marche sans problème.';

  @override
  String get pddsDesc3 =>
      'La SEP me rend la marche difficile, mais je n\'ai pas encore besoin de canne ni d\'appui.';

  @override
  String get pddsDesc4 =>
      'J\'utilise une canne ou un appui pour marcher, surtout hors de chez moi ou sur de longues distances.';

  @override
  String get pddsDesc5 =>
      'J\'ai besoin d\'une canne ou d\'un appui pour presque tout, y compris sur de courtes distances.';

  @override
  String get pddsDesc6 =>
      'J\'ai besoin d\'un appui des deux côtés (deux cannes, béquilles ou déambulateur) pour marcher.';

  @override
  String get pddsDesc7 =>
      'Je me déplace surtout en fauteuil roulant ou en scooter ; je ne fais que quelques pas.';

  @override
  String get pddsDesc8 =>
      'Je passe la plus grande partie de la journée au lit.';

  @override
  String get fatigaMfisTitulo => 'Fatigue (MFIS-5)';

  @override
  String get mfisEvolucion => 'Évolution (0–20)';

  @override
  String get mfisEvolucionPie =>
      'Plus le nombre est élevé, plus l\'impact de la fatigue est important. Du plus ancien (à gauche) au plus récent.';

  @override
  String get mfisFabLabel => 'Faire le questionnaire';

  @override
  String get mfisTarjetaTitulo => 'Impact de la fatigue (MFIS-5)';

  @override
  String get mfisVacio =>
      'Un questionnaire de 5 questions sur la façon dont la fatigue vous a affecté au cours des 4 dernières semaines. Utile pour montrer son évolution à votre neurologue.';

  @override
  String mfisUltimoPie(String fecha) {
    return 'Dernier : $fecha. Plus le nombre est élevé, plus l\'impact est important.';
  }

  @override
  String get mfisEnunciado =>
      'En raison de votre fatigue au cours des 4 dernières semaines, à quelle fréquence…';

  @override
  String get mfisEscala => '0 = Jamais · 4 = Presque toujours';

  @override
  String mfisTotal(int total) {
    return 'Total : $total/20';
  }

  @override
  String get mfisItem0 => 'avez-vous été moins alerte ?';

  @override
  String get mfisItem1 =>
      'votre capacité à faire des choses hors de chez vous a-t-elle été limitée ?';

  @override
  String get mfisItem2 =>
      'avez-vous eu du mal à soutenir un effort physique sur de longues périodes ?';

  @override
  String get mfisItem3 =>
      'avez-vous été moins capable de terminer des tâches exigeant un effort physique ?';

  @override
  String get mfisItem4 => 'avez-vous eu du mal à vous concentrer ?';

  @override
  String get mfisResp0 => 'Jamais';

  @override
  String get mfisResp1 => 'Rarement';

  @override
  String get mfisResp2 => 'Parfois';

  @override
  String get mfisResp3 => 'Souvent';

  @override
  String get mfisResp4 => 'Presque toujours';

  @override
  String get notaOpcional => 'Note (facultatif)';

  @override
  String get eliminar => 'Supprimer';

  @override
  String get campoFecha => 'Date';

  @override
  String get caidasTitulo => 'Chutes';

  @override
  String get caidasVacio =>
      'Vous n\'avez encore enregistré aucune chute. Appuyez sur « Enregistrer une chute » quand elle se produit ; en tenir le compte aide votre neurologue à évaluer le risque.';

  @override
  String get caidasFab => 'Enregistrer une chute';

  @override
  String get caidasResumenTitulo => 'Chutes enregistrées';

  @override
  String caidasResumenPie(int total) {
    return 'au cours des 90 derniers jours ($total au total).';
  }

  @override
  String get caidasLesion => 'Blessure';

  @override
  String get caidasEditar => 'Modifier la chute';

  @override
  String get caidasNueva => 'Nouvelle chute';

  @override
  String get caidasQuePaso => 'Que s\'est-il passé ?';

  @override
  String get caidasSinEspecificar => 'Non précisé';

  @override
  String get caidasHuboLesion => 'Y a-t-il eu une blessure ?';

  @override
  String get caidasHuboLesionSub => 'Coup, plaie, fracture…';

  @override
  String get caidasNotaHint => 'p. ex. sous la douche, en me levant du lit';

  @override
  String get caidaEquilibrio => 'Perte d\'équilibre';

  @override
  String get caidaPierna => 'Faiblesse ou dérobement d\'une jambe';

  @override
  String get caidaTropiezo => 'Trébuchement sur un obstacle';

  @override
  String get caidaMareo => 'Étourdissement ou vertige';

  @override
  String get caidaFatiga => 'Fatigue ou faiblesse';

  @override
  String get caidaOtro => 'Autre cause';

  @override
  String get vbTitulo => 'Vessie et intestin';

  @override
  String get vbVejiga => 'Vessie';

  @override
  String get vbIntestino => 'Intestin';

  @override
  String get vbAyuda =>
      'Indiquez comment ils ont été aujourd\'hui. Votre équipe SEP le verra dans le rapport si vous l\'incluez.';

  @override
  String get vbNotaHint => 'p. ex. urgence, fuites, constipation';

  @override
  String get vbEscala0 => 'Aucune gêne';

  @override
  String get vbEscala1 => 'Légère';

  @override
  String get vbEscala2 => 'Modérée';

  @override
  String get vbEscala3 => 'Marquée';

  @override
  String get accionLlamar => 'Appeler';

  @override
  String get editar => 'Modifier';

  @override
  String get anadir => 'Ajouter';

  @override
  String get errAbrirMarcador => 'Impossible d\'ouvrir le composeur.';

  @override
  String get errAbrirEnlace => 'Impossible d\'ouvrir le lien.';

  @override
  String get equipoTitulo => 'Équipe de soins';

  @override
  String get equipoVacioTitulo => 'Votre équipe, à portée de main';

  @override
  String get equipoVacioCuerpo =>
      'Appuyez sur « Ajouter » pour garder à portée de main votre neurologue, l\'infirmier(ère) SEP ou l\'hôpital, avec un bouton d\'appel.';

  @override
  String get equipoEditar => 'Modifier le contact';

  @override
  String get equipoNuevo => 'Nouveau contact';

  @override
  String get equipoNombreVacio => 'Saisissez le nom du contact';

  @override
  String get equipoNombre => 'Nom';

  @override
  String get equipoRol => 'Rôle (facultatif)';

  @override
  String get equipoRolHint => 'p. ex. Neurologue · Infirmier(ère) SEP';

  @override
  String get equipoTelefono => 'Téléphone (facultatif)';

  @override
  String get equipoNotaHint => 'p. ex. hôpital, horaires, n° de dossier';

  @override
  String get asocTitulo => 'Associations';

  @override
  String get asocBuscar => 'Rechercher par nom ou lieu';

  @override
  String get asocIntro =>
      'Associations de sclérose en plaques en Espagne. Elles offrent soutien, rééducation et information. Source : Esclerosis Múltiple España.';

  @override
  String get asocWeb => 'Site web';

  @override
  String asocVacio(String busqueda) {
    return 'Aucune association ne correspond à « $busqueda ».';
  }

  @override
  String get diarioTitulo => 'Journal';

  @override
  String get diarioEscribirHoy => 'Écrire aujourd\'hui';

  @override
  String get diarioEditarHoy => 'Modifier aujourd\'hui';

  @override
  String get diarioVacioTitulo => 'Votre journal, à votre façon';

  @override
  String get diarioVacioCuerpo =>
      'Écrivez comment s\'est passée votre journée avec vos mots : ce que vous avez remarqué, l\'effet du traitement ou tout ce qui ne tient pas dans le bilan. C\'est juste pour vous.';

  @override
  String get diarioHint => 'Écrivez comment s\'est passée votre journée…';

  @override
  String get pregTitulo => 'Questions pour la consultation';

  @override
  String pregPendientes(int n) {
    return 'En attente · $n';
  }

  @override
  String get pregResueltas => 'Résolues';

  @override
  String get pregMarcarPendiente => 'Marquer comme en attente';

  @override
  String get pregMarcarResuelta => 'Marquer comme résolue';

  @override
  String get pregVacioTitulo => 'Tout ce que vous voulez demander';

  @override
  String get pregVacioCuerpo =>
      'Notez ici les questions qui surgissent entre les visites et marquez-les comme résolues quand on y répond. Ainsi, vous n\'arrivez pas à la consultation sans elles.';

  @override
  String get pregEditar => 'Modifier la question';

  @override
  String get pregNueva => 'Nouvelle question';

  @override
  String get pregVacia => 'Écrivez la question';

  @override
  String get pregLabel => 'Question';

  @override
  String get pregHint =>
      'p. ex. La fatigue de l\'après-midi est-elle normale ?';

  @override
  String get campoNombre => 'Nom';

  @override
  String get medTitulo => 'Médicaments';

  @override
  String get medVacioTitulo => 'Aucun médicament pour l\'instant';

  @override
  String get medVacioCuerpo =>
      'Appuyez sur « Ajouter » pour enregistrer votre traitement de fond, vos corticoïdes ou vos symptomatiques et suivre l\'observance.';

  @override
  String get medEditar => 'Modifier le médicament';

  @override
  String get medNuevo => 'Nouveau médicament';

  @override
  String get medNombreVacio => 'Saisissez le nom du médicament';

  @override
  String get medTipo => 'Type';

  @override
  String get medDosis => 'Dose (facultatif)';

  @override
  String get medDosisHint => 'p. ex. 20 mg';

  @override
  String get medPauta => 'Posologie (facultatif)';

  @override
  String get medPautaHint => 'p. ex. 1 par jour · injection hebdomadaire';

  @override
  String get medTipoTme => 'Traitement de fond';

  @override
  String get medTipoEsteroide => 'Corticoïde';

  @override
  String get medTipoSintomatico => 'Symptomatique';

  @override
  String get citasTitulo => 'Rendez-vous médicaux';

  @override
  String get citasSinCalendario => 'Aucune application d\'agenda trouvée.';

  @override
  String get citasProximas => 'À venir';

  @override
  String get citasPasadas => 'Passés';

  @override
  String get citasAlCalendario => 'Ajouter à l\'agenda';

  @override
  String get citasVacioTitulo => 'Vos prochains rendez-vous';

  @override
  String get citasVacioCuerpo =>
      'Appuyez sur « Ajouter » pour noter une visite et recevoir un rappel la veille. Vous pourrez ensuite l\'ajouter à votre agenda d\'un simple geste.';

  @override
  String get citasEditar => 'Modifier le rendez-vous';

  @override
  String get citasNueva => 'Nouveau rendez-vous';

  @override
  String get citasTituloVacio => 'Écrivez l\'objet du rendez-vous';

  @override
  String get citasPara => 'Objet';

  @override
  String get citasParaHint => 'p. ex. Neurologie · IRM · Rééducation';

  @override
  String get citasLugar => 'Lieu (facultatif)';

  @override
  String get citasLugarHint => 'p. ex. Hôpital · salle 3';

  @override
  String get citasNotaHint =>
      'p. ex. apporter les comptes rendus, venir à jeun';

  @override
  String citasAvisoTitulo(String titulo) {
    return 'Rendez-vous : $titulo';
  }

  @override
  String get suenoTitulo => 'Sommeil';

  @override
  String get suenoAMano => 'Manuel';

  @override
  String get suenoEstaNoche => 'Cette nuit';

  @override
  String get suenoMeAcoste => 'Je me suis couché';

  @override
  String get suenoMeLevante => 'Je me suis levé';

  @override
  String suenoHasDormido(String dur) {
    return 'Vous avez dormi $dur';
  }

  @override
  String get suenoVoyDormir => 'Je vais dormir';

  @override
  String get suenoMeLevanto => 'Je me lève';

  @override
  String get suenoDespertares => 'Réveils';

  @override
  String get suenoUnoMenos => 'Un de moins';

  @override
  String get suenoUnoMas => 'Un de plus';

  @override
  String get suenoEditarHoras => 'Modifier les heures à la main';

  @override
  String get suenoHorasDormidas => 'Heures dormies';

  @override
  String suenoNNoches(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nuits',
      one: '1 nuit',
    );
    return '$_temp0';
  }

  @override
  String suenoMediaPie(String dur) {
    return 'Moyenne $dur · de la nuit la plus ancienne (gauche) à aujourd\'hui (droite)';
  }

  @override
  String suenoAcosteALas(String hora) {
    return 'Je me suis couché à $hora';
  }

  @override
  String get suenoSinHoras => 'Sans heures';

  @override
  String suenoNDespertares(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n réveils',
      one: '1 réveil',
    );
    return '$_temp0';
  }

  @override
  String get suenoEditorTitulo => 'Heures de sommeil';

  @override
  String get suenoNocheDel => 'Nuit du';

  @override
  String get suenoDiaSiguiente => 'du lendemain';

  @override
  String suenoDormirias(String dur) {
    return 'Vous dormiriez $dur';
  }

  @override
  String get calBueno => 'Bon repos';

  @override
  String get calAceptable => 'Repos acceptable';

  @override
  String get calJusto => 'Repos juste';

  @override
  String get calMalo => 'Mauvais repos';

  @override
  String get aMano => 'Manuel';

  @override
  String get inyTitulo => 'Injection';

  @override
  String inyRegistrada(String sitio) {
    return 'Injection enregistrée : $sitio';
  }

  @override
  String get inyZonas => 'Zones';

  @override
  String get inySugerida => 'Prochaine zone suggérée';

  @override
  String get inySugeridaPie =>
      'Celle que vous n\'avez pas utilisée depuis le plus longtemps.';

  @override
  String get inyRegistrarHoy => 'Enregistrer ici aujourd\'hui';

  @override
  String inyUltimaVez(String x) {
    return 'Dernière fois : $x';
  }

  @override
  String get inyRegistrar => 'Enregistrer';

  @override
  String get inyEditar => 'Modifier l\'injection';

  @override
  String get inyNueva => 'Nouvelle injection';

  @override
  String get inyZona => 'Zone';

  @override
  String get inyNotaHint => 'p. ex. gêne, rougeur';

  @override
  String get inyNunca => 'jamais';

  @override
  String get inyHoy => 'aujourd\'hui';

  @override
  String get inyAyer => 'hier';

  @override
  String inyHaceDias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'il y a $n jours',
      one: 'il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get inyMusloIzq => 'Cuisse gauche';

  @override
  String get inyMusloDer => 'Cuisse droite';

  @override
  String get inyAbdomenIzq => 'Abdomen gauche';

  @override
  String get inyAbdomenDer => 'Abdomen droit';

  @override
  String get inyBrazoIzq => 'Bras gauche';

  @override
  String get inyBrazoDer => 'Bras droit';

  @override
  String get inyGluteoIzq => 'Fesse gauche';

  @override
  String get inyGluteoDer => 'Fesse droite';

  @override
  String get campoTelefono => 'Téléphone';

  @override
  String get urgTitulo => 'Carte d\'urgence';

  @override
  String get urgPdfError => 'Impossible de générer le PDF.';

  @override
  String get urgAyuda =>
      'Montrez-la aux urgences ou partagez-la en PDF pour l\'imprimer. Ce sont les informations que vous fournissez ; elles ne remplacent pas votre dossier médical.';

  @override
  String get urgGenerando => 'Génération…';

  @override
  String get urgCompartir => 'Partager le PDF';

  @override
  String get urgVacioTitulo => 'Vous n\'avez pas encore rempli la carte';

  @override
  String get urgVacioCuerpo =>
      'Notez votre diagnostic, vos allergies, votre groupe sanguin, les alertes et un contact. Le traitement est repris uniquement de vos médicaments.';

  @override
  String get urgRellenar => 'Remplir';

  @override
  String get urgSubcabecera => 'Personne atteinte de sclérose en plaques (SEP)';

  @override
  String get urgAvisos => 'Alertes importantes';

  @override
  String get urgDiagnostico => 'Diagnostic';

  @override
  String get urgGrupo => 'Groupe sanguin';

  @override
  String get urgAlergias => 'Allergies';

  @override
  String get urgTratamiento => 'Traitement actuel';

  @override
  String get urgContacto => 'Contact d\'urgence';

  @override
  String get urgEmDefault => 'Sclérose en plaques';

  @override
  String get urgDiagLabel => 'Diagnostic / type de SEP';

  @override
  String get urgDiagHint => 'p. ex. SEP récurrente-rémittente';

  @override
  String get urgAlergiasHint => 'médicaments, latex… ou « aucune connue »';

  @override
  String get urgAvisosHint => 'p. ex. sous traitement immunosuppresseur';

  @override
  String get urgDelEquipo => 'De l\'équipe';

  @override
  String get urgSinContactos => 'Vous n\'avez aucun contact dans votre équipe.';

  @override
  String get dolorTitulo => 'Carte de la douleur';

  @override
  String get dolorElegirDia => 'Choisir le jour';

  @override
  String dolorDia(String fecha) {
    return 'Jour : $fecha';
  }

  @override
  String dolorDiaHoy(String fecha) {
    return 'Jour : $fecha (aujourd\'hui)';
  }

  @override
  String dolorInstruccion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zones marquées',
      one: '1 zone marquée',
    );
    return 'Touchez une zone pour marquer la douleur ; chaque appui augmente l\'intensité puis revient à zéro. $_temp0.';
  }

  @override
  String get dolorFrente => 'Avant';

  @override
  String get dolorEspalda => 'Dos';

  @override
  String get dolorDiasConDolor => 'Jours avec douleur';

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
  String get escDolor0 => 'Pas de douleur';

  @override
  String get escDolor1 => 'Légère';

  @override
  String get escDolor2 => 'Modérée';

  @override
  String get escDolor3 => 'Intense';

  @override
  String get zdCabeza => 'Tête';

  @override
  String get zdCuello => 'Cou';

  @override
  String get zdHombroIzq => 'Épaule gauche';

  @override
  String get zdHombroDer => 'Épaule droite';

  @override
  String get zdPecho => 'Poitrine';

  @override
  String get zdBrazoIzq => 'Bras gauche';

  @override
  String get zdBrazoDer => 'Bras droit';

  @override
  String get zdAbdomen => 'Abdomen';

  @override
  String get zdManoIzq => 'Main gauche';

  @override
  String get zdManoDer => 'Main droite';

  @override
  String get zdMusloIzq => 'Cuisse gauche';

  @override
  String get zdMusloDer => 'Cuisse droite';

  @override
  String get zdRodillaIzq => 'Genou gauche';

  @override
  String get zdRodillaDer => 'Genou droit';

  @override
  String get zdPiernaIzq => 'Jambe gauche';

  @override
  String get zdPiernaDer => 'Jambe droite';

  @override
  String get zdPieIzq => 'Pied gauche';

  @override
  String get zdPieDer => 'Pied droit';

  @override
  String get zdNuca => 'Nuque';

  @override
  String get zdEspaldaAlta => 'Haut du dos';

  @override
  String get zdEspaldaMedia => 'Milieu du dos';

  @override
  String get zdLumbar => 'Bas du dos';

  @override
  String get zdGluteoIzq => 'Fesse gauche';

  @override
  String get zdGluteoDer => 'Fesse droite';

  @override
  String get zdGemeloIzq => 'Mollet gauche';

  @override
  String get zdGemeloDer => 'Mollet droit';

  @override
  String get pdfSinDatos => 'aucune donnée';

  @override
  String get pdfInfDocTitulo => 'Diario EM — Rapport pour la neurologie';

  @override
  String pdfInfSubject(Object desde, Object hasta) {
    return 'Résumé de la période du $desde au $hasta';
  }

  @override
  String pdfInfPie(Object pagina, Object total) {
    return 'Généré par le titulaire avec Diario EM · Page $pagina sur $total';
  }

  @override
  String get pdfInfEncTitulo => 'Rapport pour la neurologie';

  @override
  String pdfInfPeriodo(Object desde, Object hasta, Object n) {
    return 'Période du $desde au $hasta ($n jours)';
  }

  @override
  String pdfInfGenerado(Object fecha) {
    return 'Généré le $fecha';
  }

  @override
  String get pdfInfSinRegistros => 'Aucun enregistrement sur la période.';

  @override
  String get pdfInfAviso =>
      'Ces données sont enregistrées par la personne elle-même pour suivre son quotidien ; elles ne constituent pas un diagnostic et ne remplacent pas l\'évaluation médicale. Elles servent à accompagner la consultation avec l\'équipe SEP.';

  @override
  String get pdfInfResumen => 'Résumé de la période';

  @override
  String pdfInfDiasCheckin(Object a, Object b) {
    return 'Jours avec bilan : $a sur $b';
  }

  @override
  String pdfInfAnimoMedio(Object x) {
    return 'Humeur moyenne : $x';
  }

  @override
  String pdfInfFatigaMedia(Object x) {
    return 'Fatigue moyenne : $x';
  }

  @override
  String pdfInfMedia(Object etq, Object max, Object v) {
    return '$v sur $max ($etq)';
  }

  @override
  String get pdfInfSintomas => 'Symptômes';

  @override
  String get pdfInfColSintoma => 'Symptôme';

  @override
  String get pdfInfColDias => 'Jours';

  @override
  String get pdfInfColIntensidad => 'Intensité moyenne (sur 3)';

  @override
  String pdfInfDolorDias(Object n) {
    return 'Jours avec douleur enregistrée : $n';
  }

  @override
  String get pdfInfColZona => 'Zone';

  @override
  String get pdfInfBrotes => 'Poussées possibles enregistrées';

  @override
  String get pdfInfColFecha => 'Date';

  @override
  String get pdfInfColTriaje => 'Triage';

  @override
  String get pdfInfColDetalles => 'Détails';

  @override
  String get pdfInfBrDesencadenante =>
      'avec un facteur déclenchant (fièvre/chaleur…)';

  @override
  String get pdfInfBr24h => 'plus de 24 h';

  @override
  String get pdfInfBrNuevo => 'symptôme nouveau ou aggravé';

  @override
  String pdfInfCaidasReg(Object total) {
    return 'Chutes enregistrées : $total';
  }

  @override
  String pdfInfCaidasEnDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias jours distincts',
      one: '1 jour distinct',
    );
    return ' sur $_temp0';
  }

  @override
  String pdfInfCaidasLesion(Object n) {
    return 'Avec blessure : $n';
  }

  @override
  String get pdfInfAdherencia => 'Médicaments et observance';

  @override
  String get pdfInfColMed => 'Médicament';

  @override
  String get pdfInfColTipo => 'Type';

  @override
  String get pdfInfColDiasToma => 'Jours de prise';

  @override
  String pdfInfAdhDias(Object a, Object b) {
    return '$a sur $b';
  }

  @override
  String pdfInfSuenoNoches(Object n) {
    return 'Nuits enregistrées : $n';
  }

  @override
  String pdfInfSuenoDuracion(Object x) {
    return 'Durée moyenne : $x';
  }

  @override
  String pdfInfSuenoDespertares(Object x) {
    return 'Réveils moyens par nuit : $x';
  }

  @override
  String pdfInfSuenoValoracion(Object etq) {
    return 'Évaluation moyenne : $etq';
  }

  @override
  String pdfInfFatUltimo(Object n) {
    return 'Dernier résultat : $n sur 20';
  }

  @override
  String pdfInfFecha(Object fecha) {
    return ' ($fecha)';
  }

  @override
  String pdfInfFatCuestionarios(Object n) {
    return 'Questionnaires sur la période : $n';
  }

  @override
  String get pdfInfFatNota =>
      'Plus le score est élevé, plus l\'impact de la fatigue est important (0–20).';

  @override
  String get pdfInfPddsTitulo => 'Handicap (PDDS, auto-évaluation)';

  @override
  String pdfInfPddsUltimo(Object etq, Object n) {
    return 'Dernier niveau : $n sur 8 — $etq';
  }

  @override
  String pdfInfPddsRegistros(Object n) {
    return 'Enregistrements sur la période : $n';
  }

  @override
  String get pdfInfPddsNota =>
      'Échelle d\'auto-évaluation (0 normal … 8 alité) ; indicative, elle ne remplace pas l\'EDSS de la consultation.';

  @override
  String pdfInfVbDias(Object n) {
    return 'Jours enregistrés : $n';
  }

  @override
  String pdfInfVbSin(Object nombre) {
    return '$nombre : aucune gêne enregistrée';
  }

  @override
  String pdfInfVbCon(String nombre, int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias jours',
      one: '1 jour',
    );
    return '$nombre : gêne sur $_temp0';
  }

  @override
  String pdfInfVbMedia(Object media) {
    return ', intensité moyenne $media sur 3';
  }

  @override
  String get pdfUrgDocTitulo => 'Diario EM — Carte d\'urgence';

  @override
  String get pdfUrgDocSubject => 'Carte d\'urgence (sclérose en plaques)';

  @override
  String get pdfUrgPie =>
      'Informations fournies par la personne elle-même avec Diario EM. Elles ne remplacent pas le dossier médical ; à vérifier avec l\'équipe médicale dès que possible.';

  @override
  String pdfUrgActualizada(Object fecha) {
    return 'Mise à jour le $fecha';
  }
}
