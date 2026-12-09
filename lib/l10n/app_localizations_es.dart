// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get navHoy => 'Hoy';

  @override
  String get navHistorial => 'Historial';

  @override
  String get navInforme => 'Informe';

  @override
  String get navMas => 'Más';

  @override
  String get ajustesIdioma => 'Idioma';

  @override
  String get ajustesIdiomaAuto => 'Automático (sistema)';

  @override
  String get checkinGuardado => 'Check-in de hoy guardado';

  @override
  String get hoyComoEstas => '¿Cómo estás hoy?';

  @override
  String get hoyTodoAnotado => 'Todo anotado por hoy';

  @override
  String get hoyCheckinTitulo => 'Tu check-in de hoy';

  @override
  String get hoyCheckinSubtitulo => 'Ánimo, fatiga y una nota. Un toque.';

  @override
  String get hoyHacerCheckin => 'Hacer el check-in';

  @override
  String get hoyEditarCheckin => 'Editar el check-in de hoy';

  @override
  String get hoySintomasTitulo => 'Síntomas de hoy';

  @override
  String get hoyTocaRegistrar => 'Toca para registrar';

  @override
  String hoySintomasRegistrados(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registrados',
      one: '1 registrado',
    );
    return '$_temp0';
  }

  @override
  String get hoyBroteTitulo => 'Registrar un brote';

  @override
  String get hoyBroteSubtitulo => '¿Un síntoma nuevo o que va a peor?';

  @override
  String get hoyRachaEmpieza => 'Empieza tu racha hoy';

  @override
  String hoyRacha(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Racha de $count días',
      one: 'Racha de 1 día',
    );
    return '$_temp0';
  }

  @override
  String get hoyPatronesTitulo => 'Tus patrones';

  @override
  String hoyPatronesProgreso(int dias, int min) {
    return 'Llevas $dias de $min días con check-in. Sigue registrando y aquí verás posibles relaciones (por ejemplo, entre el calor y tu fatiga).';
  }

  @override
  String hoyPatronesSinRelaciones(int dias) {
    return 'Con tus $dias días registrados, de momento no hay relaciones claras en tus datos.';
  }

  @override
  String hoyPatronesSegun(String fuerza, int n) {
    return 'Relación $fuerza, según $n días.';
  }

  @override
  String get hoyRelacionFuerte => 'fuerte';

  @override
  String get hoyRelacionModerada => 'moderada';

  @override
  String get hoyPatronesAviso =>
      'Son posibles relaciones en tus datos, no causas. Coméntalas con tu neurólogo.';

  @override
  String get ajustesTitulo => 'Ajustes';

  @override
  String get ajustesRecordatorio => 'Recordatorio';

  @override
  String get recordatorioDiario => 'Recordatorio diario de medicación';

  @override
  String get recordatorioSub => 'Un aviso al día, en el dispositivo';

  @override
  String get hora => 'Hora';

  @override
  String get ajustesAvisoPermiso =>
      'Activa las notificaciones de la app en los ajustes del teléfono para usar el recordatorio.';

  @override
  String get ajustesApariencia => 'Apariencia';

  @override
  String get ajustesTema => 'Tema';

  @override
  String get temaClaro => 'Claro';

  @override
  String get temaAuto => 'Auto';

  @override
  String get temaOscuro => 'Oscuro';

  @override
  String get tamanoTexto => 'Tamaño del texto';

  @override
  String get escalaNormal => 'Normal';

  @override
  String get escalaGrande => 'Grande';

  @override
  String get escalaMuyGrande => 'Muy grande';

  @override
  String get ajustesTusDatos => 'Tus datos';

  @override
  String get borrarMisDatos => 'Borrar todos mis datos';

  @override
  String get noSePuedeDeshacer => 'No se puede deshacer';

  @override
  String get borrarTitulo => '¿Borrar todos tus datos?';

  @override
  String get borrarCuerpo =>
      'Se borrarán tus check-ins, síntomas, brotes, medicación y contactos de este dispositivo. No se puede deshacer.';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get borrarTodo => 'Borrar todo';

  @override
  String get borradoHecho => 'Se han borrado todos tus datos';

  @override
  String get ajustesCopia => 'Copia de seguridad';

  @override
  String get exportarCopia => 'Exportar copia';

  @override
  String get exportarSub => 'Guarda tus datos en un archivo';

  @override
  String get restaurarCopia => 'Restaurar copia';

  @override
  String get restaurarSub => 'Reemplaza tus datos con los de un archivo';

  @override
  String get copiaNota =>
      'Como todo se guarda solo en este móvil, exporta de vez en cuando para no perder tu historial si cambias de teléfono.';

  @override
  String get backupShareSubject => 'Copia de Diario EM';

  @override
  String get backupErrorCrear => 'No se pudo crear la copia.';

  @override
  String get backupErrorLeer => 'No se pudo leer el archivo.';

  @override
  String get restaurarTitulo => '¿Restaurar esta copia?';

  @override
  String get restaurarCuerpo =>
      'Se reemplazarán tus datos actuales por los de la copia. No se puede deshacer.';

  @override
  String get restaurarBoton => 'Restaurar';

  @override
  String get backupRestaurada => 'Copia restaurada.';

  @override
  String get backupErrorRestaurar => 'No se pudo restaurar la copia.';

  @override
  String get avisoNoAbrirEnlace => 'No se pudo abrir el enlace.';

  @override
  String get ajustesApoyar => 'Apoyar';

  @override
  String get apoyarTitulo => 'Apoya el desarrollo';

  @override
  String get apoyarCuerpo =>
      'Diario EM es gratis y seguirá siéndolo. Si te ayuda y te apetece, puedes invitar a un café para sostener el desarrollo. Es del todo opcional y no desbloquea nada.';

  @override
  String get apoyarBoton => 'Invitar a un café';

  @override
  String get ajustesAcercaDe => 'Acerca de';

  @override
  String acercaVersion(String version) {
    return 'Diario EM · versión $version';
  }

  @override
  String get acercaLocal =>
      'Todo lo que registras se guarda solo en este dispositivo: sin cuenta, sin servidor y sin enviar nada a internet. Si desinstalas la app o borras sus datos, se pierden.';

  @override
  String get acercaNoMedico => 'No es un dispositivo médico.';

  @override
  String get acercaDescripcion =>
      'Diario EM es un diario para seguir tu día a día y llevarlo a la consulta; no es un diagnóstico ni sustituye a tu equipo médico.';

  @override
  String get acercaPrivacidad => 'Política de privacidad';

  @override
  String get animoMal => 'Mal';

  @override
  String get animoRegular => 'Regular';

  @override
  String get animoBien => 'Bien';

  @override
  String get fatigaNada => 'Nada';

  @override
  String get fatigaPoca => 'Poca';

  @override
  String get fatigaMedia => 'Media';

  @override
  String get fatigaMucha => 'Mucha';

  @override
  String get calorNada => 'Nada';

  @override
  String get calorAlgo => 'Algo';

  @override
  String get calorBastante => 'Bastante';

  @override
  String get calorMucho => 'Mucho';

  @override
  String get etqFatiga => 'Fatiga';

  @override
  String get etqCalor => 'Calor';

  @override
  String get rango30 => '30 días';

  @override
  String get rango90 => '90 días';

  @override
  String get rango6meses => '6 meses';

  @override
  String get rango1ano => '1 año';

  @override
  String get rangoTodo => 'Todo';

  @override
  String get histVacioTitulo => 'Aún no hay nada que mostrar';

  @override
  String get histVacioCuerpo =>
      'Haz tu check-in unos días y aquí verás cómo evolucionas.';

  @override
  String get histTendencias => 'Tendencias';

  @override
  String get histFatigaTitulo => 'Fatiga (0 nada – 3 mucha)';

  @override
  String get histAnimoTitulo => 'Ánimo (0 mal – 2 bien)';

  @override
  String get histSintomasTitulo => 'Síntomas (0 – 3)';

  @override
  String get histDiasRegistrados => 'Días registrados';

  @override
  String get histBrotes => 'Brotes';

  @override
  String histNSintomas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count síntomas',
      one: '1 síntoma',
    );
    return '$_temp0';
  }

  @override
  String get informeTitulo => 'Informe para el neurólogo';

  @override
  String get informeEligePeriodo => 'Elige el periodo';

  @override
  String get informeQueIncluir => 'Qué incluir';

  @override
  String get informeIncluira => 'El informe incluirá';

  @override
  String get informeResumenPeriodo => 'Resumen del periodo';

  @override
  String get tituloSintomas => 'Síntomas';

  @override
  String get mapaDolor => 'Mapa del dolor';

  @override
  String get posiblesBrotes => 'Posibles brotes';

  @override
  String get caidas => 'Caídas';

  @override
  String get medicacionAdherencia => 'Medicación y adherencia';

  @override
  String get sueno => 'Sueño';

  @override
  String get fatigaMfis5 => 'Fatiga (MFIS-5)';

  @override
  String get discapacidadPdds => 'Discapacidad (PDDS)';

  @override
  String get vejigaIntestino => 'Vejiga e intestino';

  @override
  String get misPreguntas => 'Mis preguntas';

  @override
  String informePreguntasPendientes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pendientes, al final',
      one: '1 pendiente, al final',
    );
    return '$_temp0';
  }

  @override
  String get informeGenerando => 'Generando…';

  @override
  String get informeGenerar => 'Generar PDF y compartir';

  @override
  String get informeVacioPeriodo =>
      'Aún no hay nada registrado en este periodo.';

  @override
  String get informeErrorPdf => 'No se pudo generar el PDF.';

  @override
  String get previoDiasCheckin => 'Días con check-in';

  @override
  String get previoAnimoMedio => 'Ánimo medio';

  @override
  String get previoFatigaMedia => 'Fatiga media';

  @override
  String get previoSintomasDistintos => 'Síntomas distintos';

  @override
  String get previoDiasDolor => 'Días con dolor';

  @override
  String get previoMedsConToma => 'Medicamentos con alguna toma';

  @override
  String get previoNochesSueno => 'Noches de sueño';

  @override
  String get previoDiasVb => 'Días con vejiga/intestino';

  @override
  String previoDeN(String a, String b) {
    return '$a de $b';
  }

  @override
  String get masDiario => 'Diario';

  @override
  String get masDiarioSub => 'Una nota libre por día, a tu aire';

  @override
  String get masSuenoSub => 'Cuándo te acuestas y te levantas, y despertares';

  @override
  String get masFatigaSub => 'Cuestionario breve del impacto de la fatiga';

  @override
  String get masPddsSub => 'Autoevaluación de tu discapacidad, 0 a 8';

  @override
  String get masVbSub => 'Molestias urinarias e intestinales, en discreto';

  @override
  String get masCaidasSub => 'Apunta caídas y tropiezos, y si hubo lesión';

  @override
  String get masDolorSub => 'Marca en la silueta dónde y cuánto duele';

  @override
  String get masMedicacion => 'Medicación';

  @override
  String get masMedicacionSub => 'Tratamientos, tomas y recordatorio';

  @override
  String get masInyeccion => 'Inyección';

  @override
  String get masInyeccionSub => 'Rotación del sitio de pinchazo';

  @override
  String get masCitas => 'Citas médicas';

  @override
  String get masCitasSub => 'Próximas visitas, con aviso y calendario';

  @override
  String get masPreguntas => 'Preguntas para la consulta';

  @override
  String get masPreguntasSub =>
      'Apunta dudas y márcalas cuando te las respondan';

  @override
  String get masEquipo => 'Equipo de atención';

  @override
  String get masEquipoSub => 'Tus contactos, con botón de llamar';

  @override
  String get masUrgencias => 'Tarjeta de urgencias';

  @override
  String get masUrgenciasSub => 'Lo imprescindible para enseñar en urgencias';

  @override
  String get masAsociaciones => 'Asociaciones';

  @override
  String get masAsociacionesSub =>
      'Asociaciones de EM en España, con llamar y web';

  @override
  String get masAjustesSub => 'Recordatorio, tus datos y acerca de';

  @override
  String get guardar => 'Guardar';

  @override
  String get intensidadNo => 'No';

  @override
  String get intensidadLeve => 'Leve';

  @override
  String get intensidadMod => 'Mod.';

  @override
  String get intensidadInt => 'Int.';

  @override
  String get catNeuroMotor => 'Neurológico y motor';

  @override
  String get catVision => 'Visión';

  @override
  String get catCognicion => 'Cognición';

  @override
  String get catHabla => 'Habla y deglución';

  @override
  String get catVejigaIntimidad => 'Vejiga, intestino e intimidad';

  @override
  String get catEnergiaCalor => 'Energía y calor';

  @override
  String get sintHormigueo => 'Hormigueo o entumecimiento';

  @override
  String get sintEspasticidad => 'Espasticidad o rigidez';

  @override
  String get sintDebilidad => 'Debilidad muscular';

  @override
  String get sintTemblor => 'Temblor';

  @override
  String get sintCoordinacion => 'Falta de coordinación (ataxia)';

  @override
  String get sintEquilibrio => 'Problemas de equilibrio';

  @override
  String get sintVertigo => 'Vértigo o mareo';

  @override
  String get sintDolor => 'Dolor neuropático';

  @override
  String get sintAbrazo => 'Abrazo de la EM (opresión en el tronco)';

  @override
  String get sintVisionBorrosa => 'Visión borrosa';

  @override
  String get sintVisionDoble => 'Visión doble';

  @override
  String get sintNeuritis => 'Dolor o pérdida de visión en un ojo';

  @override
  String get sintNiebla => 'Niebla mental (concentración o memoria)';

  @override
  String get sintHabla => 'Dificultad al hablar';

  @override
  String get sintTragar => 'Dificultad al tragar';

  @override
  String get sintVejiga => 'Problemas de vejiga (urgencia o frecuencia)';

  @override
  String get sintIntestino => 'Estreñimiento o problemas intestinales';

  @override
  String get sintSexual => 'Problemas de intimidad o sexuales';

  @override
  String get sintSueno => 'Mala calidad del sueño';

  @override
  String get sintCalor => 'Sensibilidad al calor';

  @override
  String get broteTitulo => 'Registrar un brote';

  @override
  String get broteDesencadenante => '¿Hay fiebre, infección o calor/ejercicio?';

  @override
  String get broteDesencadenanteSub => 'Desencadenantes de pseudobrote';

  @override
  String get broteMayor24h => '¿Dura más de 24 horas?';

  @override
  String get broteSintomaNuevo => '¿Es un síntoma nuevo o que empeora?';

  @override
  String get broteNotaLabel => 'Nota (opcional)';

  @override
  String get broteNotaHint => 'Qué síntoma, desde cuándo…';

  @override
  String get broteGuardar => 'Guardar brote';

  @override
  String get broteCatBrote => 'Posible brote';

  @override
  String get broteCatPseudobrote => 'Posible pseudobrote';

  @override
  String get broteCatVigilar => 'En observación';

  @override
  String get broteTituloBrote => 'Encaja con un brote';

  @override
  String get broteTituloPseudobrote => 'Podría ser un pseudobrote';

  @override
  String get broteTituloVigilar => 'Aún es pronto para saberlo';

  @override
  String get broteConsejoBrote =>
      'Un síntoma nuevo o que empeora, de más de 24 horas y sin un desencadenante claro (fiebre, infección, calor…), encaja con el patrón de un brote. Contacta pronto con tu neurólogo o la enfermería de EM.';

  @override
  String get broteConsejoPseudobrote =>
      'Un desencadenante como la fiebre, una infección (muy a menudo de orina), el calor o el ejercicio (fenómeno de Uhthoff) puede empeorar tus síntomas sin que haya daño nuevo. Corrige la causa: trata la infección, refréscate, hidrátate y descansa. Importante: tener un desencadenante no descarta un brote real; si el síntoma es intenso, nuevo o no mejora al corregir la causa, llama a tu equipo de EM.';

  @override
  String get broteConsejoVigilar =>
      'Anota cómo evoluciona. Si un síntoma nuevo o que empeora dura más de 24 horas sin un desencadenante claro, trátalo como un posible brote y llama a tu neurólogo. Si aparece de forma muy brusca o es grave, no esperes.';

  @override
  String get broteAviso =>
      'Esto es orientación, no un diagnóstico. Ante señales graves o de aparición muy brusca (pérdida de visión, debilidad intensa, dificultad para hablar, tragar o caminar, problemas de equilibrio), busca atención médica urgente.';

  @override
  String get pddsTitulo => 'Discapacidad (PDDS)';

  @override
  String get pddsEvolucion => 'Evolución (0–8)';

  @override
  String get pddsEvolucionPie =>
      'A mayor número, mayor discapacidad. De la más antigua (izquierda) a la más reciente.';

  @override
  String get pddsFabLabel => 'Registrar nivel';

  @override
  String get pddsTarjetaTitulo => 'Nivel de discapacidad (PDDS)';

  @override
  String get pddsVacio =>
      'Una autoevaluación de tu discapacidad en 9 niveles, del 0 (normal) al 8 (encamado). Útil para enseñar su evolución al neurólogo; no sustituye su valoración.';

  @override
  String pddsUltimoPie(String fecha) {
    return 'Último, el $fecha. A mayor número, mayor discapacidad.';
  }

  @override
  String get pddsSelectorTitulo => 'Nivel PDDS';

  @override
  String get pddsPregunta => '¿Cuál describe mejor tu situación hoy?';

  @override
  String get pddsNivel0 => 'Normal';

  @override
  String get pddsNivel1 => 'Discapacidad leve';

  @override
  String get pddsNivel2 => 'Discapacidad moderada';

  @override
  String get pddsNivel3 => 'Dificultad para caminar';

  @override
  String get pddsNivel4 => 'Bastón ocasional';

  @override
  String get pddsNivel5 => 'Bastón constante';

  @override
  String get pddsNivel6 => 'Apoyo en ambos lados';

  @override
  String get pddsNivel7 => 'Silla de ruedas';

  @override
  String get pddsNivel8 => 'Encamado';

  @override
  String get pddsDesc0 =>
      'Sin síntomas o solo molestias leves (por ejemplo, sensitivas) que no me limitan la actividad.';

  @override
  String get pddsDesc1 =>
      'Tengo algunos síntomas de la EM, pero no me limitan la actividad.';

  @override
  String get pddsDesc2 =>
      'Los síntomas me limitan algunas actividades, pero camino sin problema.';

  @override
  String get pddsDesc3 =>
      'La EM me dificulta caminar, pero todavía no necesito bastón ni apoyo.';

  @override
  String get pddsDesc4 =>
      'Uso bastón o apoyo para caminar, sobre todo fuera de casa o en distancias largas.';

  @override
  String get pddsDesc5 =>
      'Necesito bastón o apoyo para casi todo, también en distancias cortas.';

  @override
  String get pddsDesc6 =>
      'Necesito apoyo a ambos lados (dos bastones, muletas o andador) para caminar.';

  @override
  String get pddsDesc7 =>
      'Me desplazo sobre todo en silla de ruedas o scooter; solo doy unos pasos.';

  @override
  String get pddsDesc8 => 'Paso la mayor parte del día en cama.';

  @override
  String get fatigaMfisTitulo => 'Fatiga (MFIS-5)';

  @override
  String get mfisEvolucion => 'Evolución (0–20)';

  @override
  String get mfisEvolucionPie =>
      'A mayor número, mayor impacto de la fatiga. De la más antigua (izquierda) a la más reciente.';

  @override
  String get mfisFabLabel => 'Hacer cuestionario';

  @override
  String get mfisTarjetaTitulo => 'Impacto de la fatiga (MFIS-5)';

  @override
  String get mfisVacio =>
      'Un cuestionario de 5 preguntas sobre cómo te ha afectado la fatiga en las últimas 4 semanas. Útil para enseñar su evolución al neurólogo.';

  @override
  String mfisUltimoPie(String fecha) {
    return 'Último, el $fecha. A mayor número, mayor impacto.';
  }

  @override
  String get mfisEnunciado =>
      'Por tu fatiga durante las últimas 4 semanas, ¿con qué frecuencia…';

  @override
  String get mfisEscala => '0 = Nunca · 4 = Casi siempre';

  @override
  String mfisTotal(int total) {
    return 'Total: $total/20';
  }

  @override
  String get mfisItem0 => 'has estado menos alerta?';

  @override
  String get mfisItem1 =>
      'has tenido limitada tu capacidad de hacer cosas fuera de casa?';

  @override
  String get mfisItem2 =>
      'te ha costado mantener el esfuerzo físico durante periodos largos?';

  @override
  String get mfisItem3 =>
      'has sido menos capaz de completar tareas que requieren esfuerzo físico?';

  @override
  String get mfisItem4 => 'te ha costado concentrarte?';

  @override
  String get mfisResp0 => 'Nunca';

  @override
  String get mfisResp1 => 'Pocas veces';

  @override
  String get mfisResp2 => 'A veces';

  @override
  String get mfisResp3 => 'A menudo';

  @override
  String get mfisResp4 => 'Casi siempre';

  @override
  String get notaOpcional => 'Nota (opcional)';

  @override
  String get eliminar => 'Eliminar';

  @override
  String get campoFecha => 'Fecha';

  @override
  String get caidasTitulo => 'Caídas';

  @override
  String get caidasVacio =>
      'Aún no has registrado ninguna caída. Toca «Registrar caída» cuando ocurra; llevar la cuenta ayuda a tu neurólogo a valorar el riesgo.';

  @override
  String get caidasFab => 'Registrar caída';

  @override
  String get caidasResumenTitulo => 'Caídas registradas';

  @override
  String caidasResumenPie(int total) {
    return 'en los últimos 90 días ($total en total).';
  }

  @override
  String get caidasLesion => 'Lesión';

  @override
  String get caidasEditar => 'Editar caída';

  @override
  String get caidasNueva => 'Nueva caída';

  @override
  String get caidasQuePaso => '¿Qué pasó?';

  @override
  String get caidasSinEspecificar => 'Sin especificar';

  @override
  String get caidasHuboLesion => '¿Hubo lesión?';

  @override
  String get caidasHuboLesionSub => 'Golpe, herida, fractura…';

  @override
  String get caidasNotaHint => 'p. ej. en la ducha, al levantarme de la cama';

  @override
  String get caidaEquilibrio => 'Pérdida de equilibrio';

  @override
  String get caidaPierna => 'Fallo o debilidad en una pierna';

  @override
  String get caidaTropiezo => 'Tropiezo con un obstáculo';

  @override
  String get caidaMareo => 'Mareo o vértigo';

  @override
  String get caidaFatiga => 'Cansancio o debilidad';

  @override
  String get caidaOtro => 'Otra causa';

  @override
  String get vbTitulo => 'Vejiga e intestino';

  @override
  String get vbVejiga => 'Vejiga';

  @override
  String get vbIntestino => 'Intestino';

  @override
  String get vbAyuda =>
      'Marca cómo te han ido hoy. Lo verá tu equipo de EM en el informe si lo incluyes.';

  @override
  String get vbNotaHint => 'p. ej. urgencia, escapes, estreñimiento';

  @override
  String get vbEscala0 => 'Sin molestias';

  @override
  String get vbEscala1 => 'Leve';

  @override
  String get vbEscala2 => 'Moderado';

  @override
  String get vbEscala3 => 'Marcado';

  @override
  String get accionLlamar => 'Llamar';

  @override
  String get editar => 'Editar';

  @override
  String get anadir => 'Añadir';

  @override
  String get errAbrirMarcador => 'No se pudo abrir el marcador.';

  @override
  String get errAbrirEnlace => 'No se pudo abrir el enlace.';

  @override
  String get equipoTitulo => 'Equipo de atención';

  @override
  String get equipoVacioTitulo => 'Tu equipo, a mano';

  @override
  String get equipoVacioCuerpo =>
      'Pulsa «Añadir» para tener a mano a tu neurólogo, la enfermería de EM o el hospital, con botón de llamar.';

  @override
  String get equipoEditar => 'Editar contacto';

  @override
  String get equipoNuevo => 'Nuevo contacto';

  @override
  String get equipoNombreVacio => 'Escribe el nombre del contacto';

  @override
  String get equipoNombre => 'Nombre';

  @override
  String get equipoRol => 'Rol (opcional)';

  @override
  String get equipoRolHint => 'p. ej. Neuróloga · Enfermería de EM';

  @override
  String get equipoTelefono => 'Teléfono (opcional)';

  @override
  String get equipoNotaHint => 'p. ej. hospital, horario, nº de historia';

  @override
  String get asocTitulo => 'Asociaciones';

  @override
  String get asocBuscar => 'Buscar por nombre o lugar';

  @override
  String get asocIntro =>
      'Asociaciones de esclerosis múltiple en España. Dan apoyo, rehabilitación e información. Fuente: Esclerosis Múltiple España.';

  @override
  String get asocWeb => 'Web';

  @override
  String asocVacio(String busqueda) {
    return 'Ninguna asociación coincide con «$busqueda».';
  }

  @override
  String get diarioTitulo => 'Diario';

  @override
  String get diarioEscribirHoy => 'Escribir hoy';

  @override
  String get diarioEditarHoy => 'Editar hoy';

  @override
  String get diarioVacioTitulo => 'Tu diario, a tu aire';

  @override
  String get diarioVacioCuerpo =>
      'Escribe cómo ha ido el día con tus palabras: lo que notaste, cómo te sentó la medicación o cualquier cosa que no cabe en el check-in. Es solo para ti.';

  @override
  String get diarioHint => 'Escribe cómo ha ido el día…';

  @override
  String get pregTitulo => 'Preguntas para la consulta';

  @override
  String pregPendientes(int n) {
    return 'Pendientes · $n';
  }

  @override
  String get pregResueltas => 'Resueltas';

  @override
  String get pregMarcarPendiente => 'Marcar como pendiente';

  @override
  String get pregMarcarResuelta => 'Marcar como resuelta';

  @override
  String get pregVacioTitulo => 'Lo que quieras preguntar';

  @override
  String get pregVacioCuerpo =>
      'Apunta aquí las dudas que te surjan entre visitas y márcalas como resueltas cuando te las respondan. Así no llegas a la consulta sin ellas.';

  @override
  String get pregEditar => 'Editar pregunta';

  @override
  String get pregNueva => 'Nueva pregunta';

  @override
  String get pregVacia => 'Escribe la pregunta';

  @override
  String get pregLabel => 'Pregunta';

  @override
  String get pregHint => 'p. ej. ¿El cansancio de las tardes es normal?';

  @override
  String get campoNombre => 'Nombre';

  @override
  String get medTitulo => 'Medicación';

  @override
  String get medVacioTitulo => 'Sin medicamentos todavía';

  @override
  String get medVacioCuerpo =>
      'Pulsa «Añadir» para registrar tu TME, esteroides o sintomáticos y llevar la adherencia.';

  @override
  String get medEditar => 'Editar medicamento';

  @override
  String get medNuevo => 'Nuevo medicamento';

  @override
  String get medNombreVacio => 'Escribe el nombre del medicamento';

  @override
  String get medTipo => 'Tipo';

  @override
  String get medDosis => 'Dosis (opcional)';

  @override
  String get medDosisHint => 'p. ej. 20 mg';

  @override
  String get medPauta => 'Pauta (opcional)';

  @override
  String get medPautaHint => 'p. ej. 1 al día · inyección semanal';

  @override
  String get medTipoTme => 'TME';

  @override
  String get medTipoEsteroide => 'Esteroide';

  @override
  String get medTipoSintomatico => 'Sintomático';

  @override
  String get citasTitulo => 'Citas médicas';

  @override
  String get citasSinCalendario => 'No se encontró una app de calendario.';

  @override
  String get citasProximas => 'Próximas';

  @override
  String get citasPasadas => 'Pasadas';

  @override
  String get citasAlCalendario => 'Añadir al calendario';

  @override
  String get citasVacioTitulo => 'Tus próximas citas';

  @override
  String get citasVacioCuerpo =>
      'Pulsa «Añadir» para apuntar una visita y recibir un aviso el día antes. Luego puedes añadirla a tu calendario con un toque.';

  @override
  String get citasEditar => 'Editar cita';

  @override
  String get citasNueva => 'Nueva cita';

  @override
  String get citasTituloVacio => 'Escribe para qué es la cita';

  @override
  String get citasPara => 'Para qué';

  @override
  String get citasParaHint => 'p. ej. Neurología · Resonancia · Rehabilitación';

  @override
  String get citasLugar => 'Lugar (opcional)';

  @override
  String get citasLugarHint => 'p. ej. Hospital · consulta 3';

  @override
  String get citasNotaHint => 'p. ej. llevar informes, ir en ayunas';

  @override
  String citasAvisoTitulo(String titulo) {
    return 'Cita: $titulo';
  }

  @override
  String get suenoTitulo => 'Sueño';

  @override
  String get suenoAMano => 'A mano';

  @override
  String get suenoEstaNoche => 'Esta noche';

  @override
  String get suenoMeAcoste => 'Me acosté';

  @override
  String get suenoMeLevante => 'Me levanté';

  @override
  String suenoHasDormido(String dur) {
    return 'Has dormido $dur';
  }

  @override
  String get suenoVoyDormir => 'Me voy a dormir';

  @override
  String get suenoMeLevanto => 'Me levanto';

  @override
  String get suenoDespertares => 'Despertares';

  @override
  String get suenoUnoMenos => 'Uno menos';

  @override
  String get suenoUnoMas => 'Uno más';

  @override
  String get suenoEditarHoras => 'Editar las horas a mano';

  @override
  String get suenoHorasDormidas => 'Horas dormidas';

  @override
  String suenoNNoches(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n noches',
      one: '1 noche',
    );
    return '$_temp0';
  }

  @override
  String suenoMediaPie(String dur) {
    return 'Media $dur · de la noche más antigua (izquierda) a hoy (derecha)';
  }

  @override
  String suenoAcosteALas(String hora) {
    return 'Me acosté a las $hora';
  }

  @override
  String get suenoSinHoras => 'Sin horas';

  @override
  String suenoNDespertares(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n despertares',
      one: '1 despertar',
    );
    return '$_temp0';
  }

  @override
  String get suenoEditorTitulo => 'Horas de sueño';

  @override
  String get suenoNocheDel => 'Noche del';

  @override
  String get suenoDiaSiguiente => 'del día siguiente';

  @override
  String suenoDormirias(String dur) {
    return 'Dormirías $dur';
  }

  @override
  String get calBueno => 'Buen descanso';

  @override
  String get calAceptable => 'Descanso aceptable';

  @override
  String get calJusto => 'Descanso justo';

  @override
  String get calMalo => 'Mal descanso';

  @override
  String get aMano => 'A mano';

  @override
  String get inyTitulo => 'Inyección';

  @override
  String inyRegistrada(String sitio) {
    return 'Inyección registrada en $sitio';
  }

  @override
  String get inyZonas => 'Zonas';

  @override
  String get inySugerida => 'Siguiente zona sugerida';

  @override
  String get inySugeridaPie => 'La que llevas más tiempo sin usar.';

  @override
  String get inyRegistrarHoy => 'Registrar hoy aquí';

  @override
  String inyUltimaVez(String x) {
    return 'Última vez: $x';
  }

  @override
  String get inyRegistrar => 'Registrar';

  @override
  String get inyEditar => 'Editar inyección';

  @override
  String get inyNueva => 'Nueva inyección';

  @override
  String get inyZona => 'Zona';

  @override
  String get inyNotaHint => 'p. ej. molestias, enrojecimiento';

  @override
  String get inyNunca => 'nunca';

  @override
  String get inyHoy => 'hoy';

  @override
  String get inyAyer => 'ayer';

  @override
  String inyHaceDias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'hace $n días',
      one: 'hace 1 día',
    );
    return '$_temp0';
  }

  @override
  String get inyMusloIzq => 'Muslo izquierdo';

  @override
  String get inyMusloDer => 'Muslo derecho';

  @override
  String get inyAbdomenIzq => 'Abdomen izquierdo';

  @override
  String get inyAbdomenDer => 'Abdomen derecho';

  @override
  String get inyBrazoIzq => 'Brazo izquierdo';

  @override
  String get inyBrazoDer => 'Brazo derecho';

  @override
  String get inyGluteoIzq => 'Glúteo izquierdo';

  @override
  String get inyGluteoDer => 'Glúteo derecho';

  @override
  String get campoTelefono => 'Teléfono';

  @override
  String get urgTitulo => 'Tarjeta de urgencias';

  @override
  String get urgPdfError => 'No se pudo generar el PDF.';

  @override
  String get urgAyuda =>
      'Enséñala en urgencias o compártela en PDF para imprimirla. Son los datos que facilitas tú; no sustituyen tu historia clínica.';

  @override
  String get urgGenerando => 'Generando…';

  @override
  String get urgCompartir => 'Compartir PDF';

  @override
  String get urgVacioTitulo => 'Aún no has rellenado la tarjeta';

  @override
  String get urgVacioCuerpo =>
      'Apunta tu diagnóstico, alergias, grupo sanguíneo, avisos y un contacto. El tratamiento se toma solo de tu medicación.';

  @override
  String get urgRellenar => 'Rellenar';

  @override
  String get urgSubcabecera => 'Persona con esclerosis múltiple (EM)';

  @override
  String get urgAvisos => 'Avisos importantes';

  @override
  String get urgDiagnostico => 'Diagnóstico';

  @override
  String get urgGrupo => 'Grupo sanguíneo';

  @override
  String get urgAlergias => 'Alergias';

  @override
  String get urgTratamiento => 'Tratamiento actual';

  @override
  String get urgContacto => 'Contacto de urgencia';

  @override
  String get urgEmDefault => 'Esclerosis múltiple';

  @override
  String get urgDiagLabel => 'Diagnóstico / tipo de EM';

  @override
  String get urgDiagHint => 'p. ej. EM remitente-recurrente';

  @override
  String get urgAlergiasHint => 'medicamentos, látex… o «ninguna conocida»';

  @override
  String get urgAvisosHint => 'p. ej. en tratamiento inmunosupresor';

  @override
  String get urgDelEquipo => 'Del equipo';

  @override
  String get urgSinContactos => 'No tienes contactos en el equipo.';

  @override
  String get dolorTitulo => 'Mapa del dolor';

  @override
  String get dolorElegirDia => 'Elegir día';

  @override
  String dolorDia(String fecha) {
    return 'Día: $fecha';
  }

  @override
  String dolorDiaHoy(String fecha) {
    return 'Día: $fecha (hoy)';
  }

  @override
  String dolorInstruccion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zonas marcadas',
      one: '1 zona marcada',
    );
    return 'Toca una zona para marcar dolor; cada toque sube la intensidad y vuelve a cero. $_temp0.';
  }

  @override
  String get dolorFrente => 'Frente';

  @override
  String get dolorEspalda => 'Espalda';

  @override
  String get dolorDiasConDolor => 'Días con dolor';

  @override
  String dolorNZonas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zonas',
      one: '1 zona',
    );
    return '$_temp0';
  }

  @override
  String get escDolor0 => 'Sin dolor';

  @override
  String get escDolor1 => 'Leve';

  @override
  String get escDolor2 => 'Moderado';

  @override
  String get escDolor3 => 'Intenso';

  @override
  String get zdCabeza => 'Cabeza';

  @override
  String get zdCuello => 'Cuello';

  @override
  String get zdHombroIzq => 'Hombro izquierdo';

  @override
  String get zdHombroDer => 'Hombro derecho';

  @override
  String get zdPecho => 'Pecho';

  @override
  String get zdBrazoIzq => 'Brazo izquierdo';

  @override
  String get zdBrazoDer => 'Brazo derecho';

  @override
  String get zdAbdomen => 'Abdomen';

  @override
  String get zdManoIzq => 'Mano izquierda';

  @override
  String get zdManoDer => 'Mano derecha';

  @override
  String get zdMusloIzq => 'Muslo izquierdo';

  @override
  String get zdMusloDer => 'Muslo derecho';

  @override
  String get zdRodillaIzq => 'Rodilla izquierda';

  @override
  String get zdRodillaDer => 'Rodilla derecha';

  @override
  String get zdPiernaIzq => 'Pierna izquierda';

  @override
  String get zdPiernaDer => 'Pierna derecha';

  @override
  String get zdPieIzq => 'Pie izquierdo';

  @override
  String get zdPieDer => 'Pie derecho';

  @override
  String get zdNuca => 'Nuca';

  @override
  String get zdEspaldaAlta => 'Espalda alta';

  @override
  String get zdEspaldaMedia => 'Espalda media';

  @override
  String get zdLumbar => 'Zona lumbar';

  @override
  String get zdGluteoIzq => 'Glúteo izquierdo';

  @override
  String get zdGluteoDer => 'Glúteo derecho';

  @override
  String get zdGemeloIzq => 'Gemelo izquierdo';

  @override
  String get zdGemeloDer => 'Gemelo derecho';

  @override
  String get pdfSinDatos => 'sin datos';

  @override
  String get pdfInfDocTitulo => 'Diario EM — Informe para neurología';

  @override
  String pdfInfSubject(Object desde, Object hasta) {
    return 'Resumen del periodo $desde a $hasta';
  }

  @override
  String pdfInfPie(Object pagina, Object total) {
    return 'Generado por el titular con Diario EM · Página $pagina de $total';
  }

  @override
  String get pdfInfEncTitulo => 'Informe para neurología';

  @override
  String pdfInfPeriodo(Object desde, Object hasta, Object n) {
    return 'Periodo del $desde al $hasta ($n días)';
  }

  @override
  String pdfInfGenerado(Object fecha) {
    return 'Generado el $fecha';
  }

  @override
  String get pdfInfSinRegistros => 'Sin registros en el periodo.';

  @override
  String get pdfInfAviso =>
      'Estos datos los registra la propia persona para seguir su día a día; no son un diagnóstico ni sustituyen la valoración médica. Sirven para acompañar la consulta con el equipo de EM.';

  @override
  String get pdfInfResumen => 'Resumen del periodo';

  @override
  String pdfInfDiasCheckin(Object a, Object b) {
    return 'Días con check-in: $a de $b';
  }

  @override
  String pdfInfAnimoMedio(Object x) {
    return 'Ánimo medio: $x';
  }

  @override
  String pdfInfFatigaMedia(Object x) {
    return 'Fatiga media: $x';
  }

  @override
  String pdfInfMedia(Object etq, Object max, Object v) {
    return '$v de $max ($etq)';
  }

  @override
  String get pdfInfSintomas => 'Síntomas';

  @override
  String get pdfInfColSintoma => 'Síntoma';

  @override
  String get pdfInfColDias => 'Días';

  @override
  String get pdfInfColIntensidad => 'Intensidad media (de 3)';

  @override
  String pdfInfDolorDias(Object n) {
    return 'Días con dolor registrado: $n';
  }

  @override
  String get pdfInfColZona => 'Zona';

  @override
  String get pdfInfBrotes => 'Posibles brotes registrados';

  @override
  String get pdfInfColFecha => 'Fecha';

  @override
  String get pdfInfColTriaje => 'Triaje';

  @override
  String get pdfInfColDetalles => 'Detalles';

  @override
  String get pdfInfBrDesencadenante => 'con desencadenante (fiebre/calor…)';

  @override
  String get pdfInfBr24h => 'más de 24 h';

  @override
  String get pdfInfBrNuevo => 'síntoma nuevo o peor';

  @override
  String pdfInfCaidasReg(Object total) {
    return 'Caídas registradas: $total';
  }

  @override
  String pdfInfCaidasEnDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias días distintos',
      one: '1 día distinto',
    );
    return ' en $_temp0';
  }

  @override
  String pdfInfCaidasLesion(Object n) {
    return 'Con lesión: $n';
  }

  @override
  String get pdfInfAdherencia => 'Medicación y adherencia';

  @override
  String get pdfInfColMed => 'Medicamento';

  @override
  String get pdfInfColTipo => 'Tipo';

  @override
  String get pdfInfColDiasToma => 'Días con toma';

  @override
  String pdfInfAdhDias(Object a, Object b) {
    return '$a de $b';
  }

  @override
  String pdfInfSuenoNoches(Object n) {
    return 'Noches registradas: $n';
  }

  @override
  String pdfInfSuenoDuracion(Object x) {
    return 'Duración media: $x';
  }

  @override
  String pdfInfSuenoDespertares(Object x) {
    return 'Despertares medios por noche: $x';
  }

  @override
  String pdfInfSuenoValoracion(Object etq) {
    return 'Valoración media: $etq';
  }

  @override
  String pdfInfFatUltimo(Object n) {
    return 'Último resultado: $n de 20';
  }

  @override
  String pdfInfFecha(Object fecha) {
    return ' ($fecha)';
  }

  @override
  String pdfInfFatCuestionarios(Object n) {
    return 'Cuestionarios en el periodo: $n';
  }

  @override
  String get pdfInfFatNota =>
      'A mayor puntuación, mayor impacto de la fatiga (0–20).';

  @override
  String get pdfInfPddsTitulo => 'Discapacidad (PDDS, autoevaluación)';

  @override
  String pdfInfPddsUltimo(Object etq, Object n) {
    return 'Último nivel: $n de 8 — $etq';
  }

  @override
  String pdfInfPddsRegistros(Object n) {
    return 'Registros en el periodo: $n';
  }

  @override
  String get pdfInfPddsNota =>
      'Escala de autoevaluación (0 normal … 8 encamado); orientativa, no sustituye la EDSS de la consulta.';

  @override
  String pdfInfVbDias(Object n) {
    return 'Días registrados: $n';
  }

  @override
  String pdfInfVbSin(Object nombre) {
    return '$nombre: sin molestias registradas';
  }

  @override
  String pdfInfVbCon(String nombre, int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias días',
      one: '1 día',
    );
    return '$nombre: molestias en $_temp0';
  }

  @override
  String pdfInfVbMedia(Object media) {
    return ', intensidad media $media de 3';
  }

  @override
  String get pdfUrgDocTitulo => 'Diario EM — Tarjeta de urgencias';

  @override
  String get pdfUrgDocSubject => 'Tarjeta de urgencias (esclerosis múltiple)';

  @override
  String get pdfUrgPie =>
      'Datos facilitados por la propia persona con Diario EM. No sustituyen la historia clínica; verifíquense con el equipo médico cuando sea posible.';

  @override
  String pdfUrgActualizada(Object fecha) {
    return 'Actualizada el $fecha';
  }
}
