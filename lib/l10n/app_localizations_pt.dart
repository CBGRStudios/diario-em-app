// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get navHoy => 'Hoje';

  @override
  String get navHistorial => 'Histórico';

  @override
  String get navInforme => 'Relatório';

  @override
  String get navMas => 'Mais';

  @override
  String get ajustesIdioma => 'Idioma';

  @override
  String get ajustesIdiomaAuto => 'Automático (sistema)';

  @override
  String get checkinGuardado => 'Check-in de hoje guardado';

  @override
  String get hoyComoEstas => 'Como está hoje?';

  @override
  String get hoyTodoAnotado => 'Tudo anotado por hoje';

  @override
  String get hoyCheckinTitulo => 'O seu check-in de hoje';

  @override
  String get hoyCheckinSubtitulo => 'Humor, fadiga e uma nota. Um toque.';

  @override
  String get hoyHacerCheckin => 'Fazer o check-in';

  @override
  String get hoyEditarCheckin => 'Editar o check-in de hoje';

  @override
  String get hoySintomasTitulo => 'Sintomas de hoje';

  @override
  String get hoyTocaRegistrar => 'Toque para registar';

  @override
  String hoySintomasRegistrados(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count registados',
      one: '1 registado',
    );
    return '$_temp0';
  }

  @override
  String get hoyBroteTitulo => 'Registar um surto';

  @override
  String get hoyBroteSubtitulo => 'Um sintoma novo ou a piorar?';

  @override
  String get hoyRachaEmpieza => 'Comece hoje a sua sequência';

  @override
  String hoyRacha(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sequência de $count dias',
      one: 'Sequência de 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get hoyPatronesTitulo => 'Os seus padrões';

  @override
  String hoyPatronesProgreso(int dias, int min) {
    return 'Tem $dias de $min dias com check-in. Continue a registar e aqui verá possíveis relações (por exemplo, entre o calor e a sua fadiga).';
  }

  @override
  String hoyPatronesSinRelaciones(int dias) {
    return 'Com os seus $dias dias registados, de momento não há relações claras nos seus dados.';
  }

  @override
  String hoyPatronesSegun(String fuerza, int n) {
    return 'Relação $fuerza, segundo $n dias.';
  }

  @override
  String get hoyRelacionFuerte => 'forte';

  @override
  String get hoyRelacionModerada => 'moderada';

  @override
  String get hoyPatronesAviso =>
      'São possíveis relações nos seus dados, não causas. Fale sobre elas com o seu neurologista.';

  @override
  String get ajustesTitulo => 'Definições';

  @override
  String get ajustesRecordatorio => 'Lembrete';

  @override
  String get recordatorioDiario => 'Lembrete diário da medicação';

  @override
  String get recordatorioSub => 'Uma notificação por dia, no dispositivo';

  @override
  String get hora => 'Hora';

  @override
  String get ajustesAvisoPermiso =>
      'Ative as notificações da aplicação nas definições do telefone para usar o lembrete.';

  @override
  String get ajustesApariencia => 'Aparência';

  @override
  String get ajustesTema => 'Tema';

  @override
  String get temaClaro => 'Claro';

  @override
  String get temaAuto => 'Auto';

  @override
  String get temaOscuro => 'Escuro';

  @override
  String get tamanoTexto => 'Tamanho do texto';

  @override
  String get escalaNormal => 'Normal';

  @override
  String get escalaGrande => 'Grande';

  @override
  String get escalaMuyGrande => 'Muito grande';

  @override
  String get ajustesTusDatos => 'Os seus dados';

  @override
  String get borrarMisDatos => 'Apagar todos os meus dados';

  @override
  String get noSePuedeDeshacer => 'Não pode ser desfeito';

  @override
  String get borrarTitulo => 'Apagar todos os seus dados?';

  @override
  String get borrarCuerpo =>
      'Os seus check-ins, sintomas, surtos, medicação e contactos serão apagados deste dispositivo. Não pode ser desfeito.';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get borrarTodo => 'Apagar tudo';

  @override
  String get borradoHecho => 'Todos os seus dados foram apagados';

  @override
  String get ajustesCopia => 'Cópia de segurança';

  @override
  String get exportarCopia => 'Exportar cópia';

  @override
  String get exportarSub => 'Guarde os seus dados num ficheiro';

  @override
  String get restaurarCopia => 'Restaurar cópia';

  @override
  String get restaurarSub => 'Substitua os seus dados pelos de um ficheiro';

  @override
  String get copiaNota =>
      'Como tudo é guardado apenas neste telemóvel, exporte de vez em quando para não perder o seu histórico se mudar de telemóvel.';

  @override
  String get backupShareSubject => 'Cópia de Diario EM';

  @override
  String get backupErrorCrear => 'Não foi possível criar a cópia.';

  @override
  String get backupErrorLeer => 'Não foi possível ler o ficheiro.';

  @override
  String get restaurarTitulo => 'Restaurar esta cópia?';

  @override
  String get restaurarCuerpo =>
      'Os seus dados atuais serão substituídos pelos da cópia. Não pode ser desfeito.';

  @override
  String get restaurarBoton => 'Restaurar';

  @override
  String get backupRestaurada => 'Cópia restaurada.';

  @override
  String get backupErrorRestaurar => 'Não foi possível restaurar a cópia.';

  @override
  String get avisoNoAbrirEnlace => 'Não foi possível abrir a ligação.';

  @override
  String get ajustesApoyar => 'Apoiar';

  @override
  String get apoyarTitulo => 'Apoie o desenvolvimento';

  @override
  String get apoyarCuerpo =>
      'Diario EM é gratuito e continuará a sê-lo. Se o ajuda e lhe apetecer, pode oferecer um café para sustentar o desenvolvimento. É totalmente opcional e não desbloqueia nada.';

  @override
  String get apoyarBoton => 'Oferecer um café';

  @override
  String get ajustesAcercaDe => 'Acerca de';

  @override
  String acercaVersion(String version) {
    return 'Diario EM · versão $version';
  }

  @override
  String get acercaLocal =>
      'Tudo o que registar é guardado apenas neste dispositivo: sem conta, sem servidor e sem enviar nada para a internet. Se desinstalar a aplicação ou apagar os seus dados, perdem-se.';

  @override
  String get acercaNoMedico => 'Não é um dispositivo médico.';

  @override
  String get acercaDescripcion =>
      'Diario EM é um diário para acompanhar o seu dia a dia e levá-lo à consulta; não é um diagnóstico nem substitui a sua equipa médica.';

  @override
  String get acercaPrivacidad => 'Política de privacidade';

  @override
  String get animoMal => 'Mal';

  @override
  String get animoRegular => 'Normal';

  @override
  String get animoBien => 'Bem';

  @override
  String get fatigaNada => 'Nenhuma';

  @override
  String get fatigaPoca => 'Pouca';

  @override
  String get fatigaMedia => 'Média';

  @override
  String get fatigaMucha => 'Muita';

  @override
  String get calorNada => 'Nenhum';

  @override
  String get calorAlgo => 'Algum';

  @override
  String get calorBastante => 'Bastante';

  @override
  String get calorMucho => 'Muito';

  @override
  String get etqFatiga => 'Fadiga';

  @override
  String get etqCalor => 'Calor';

  @override
  String get rango30 => '30 dias';

  @override
  String get rango90 => '90 dias';

  @override
  String get rango6meses => '6 meses';

  @override
  String get rango1ano => '1 ano';

  @override
  String get rangoTodo => 'Tudo';

  @override
  String get histVacioTitulo => 'Ainda não há nada para mostrar';

  @override
  String get histVacioCuerpo =>
      'Faça o seu check-in durante uns dias e aqui verá a sua evolução.';

  @override
  String get histTendencias => 'Tendências';

  @override
  String get histFatigaTitulo => 'Fadiga (0 nenhuma – 3 muita)';

  @override
  String get histAnimoTitulo => 'Humor (0 mal – 2 bem)';

  @override
  String get histSintomasTitulo => 'Sintomas (0 – 3)';

  @override
  String get histDiasRegistrados => 'Dias registados';

  @override
  String get histBrotes => 'Surtos';

  @override
  String histNSintomas(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sintomas',
      one: '1 sintoma',
    );
    return '$_temp0';
  }

  @override
  String get informeTitulo => 'Relatório para o seu neurologista';

  @override
  String get informeEligePeriodo => 'Escolha o período';

  @override
  String get informeQueIncluir => 'O que incluir';

  @override
  String get informeIncluira => 'O relatório incluirá';

  @override
  String get informeResumenPeriodo => 'Resumo do período';

  @override
  String get tituloSintomas => 'Sintomas';

  @override
  String get mapaDolor => 'Mapa da dor';

  @override
  String get posiblesBrotes => 'Possíveis surtos';

  @override
  String get caidas => 'Quedas';

  @override
  String get medicacionAdherencia => 'Medicação e adesão';

  @override
  String get sueno => 'Sono';

  @override
  String get fatigaMfis5 => 'Fadiga (MFIS-5)';

  @override
  String get discapacidadPdds => 'Incapacidade (PDDS)';

  @override
  String get vejigaIntestino => 'Bexiga e intestino';

  @override
  String get misPreguntas => 'As minhas perguntas';

  @override
  String informePreguntasPendientes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pendentes, no fim',
      one: '1 pendente, no fim',
    );
    return '$_temp0';
  }

  @override
  String get informeGenerando => 'A gerar…';

  @override
  String get informeGenerar => 'Gerar PDF e partilhar';

  @override
  String get informeVacioPeriodo => 'Ainda nada registado neste período.';

  @override
  String get informeErrorPdf => 'Não foi possível gerar o PDF.';

  @override
  String get previoDiasCheckin => 'Dias com check-in';

  @override
  String get previoAnimoMedio => 'Humor médio';

  @override
  String get previoFatigaMedia => 'Fadiga média';

  @override
  String get previoSintomasDistintos => 'Sintomas distintos';

  @override
  String get previoDiasDolor => 'Dias com dor';

  @override
  String get previoMedsConToma => 'Medicamentos tomados pelo menos uma vez';

  @override
  String get previoNochesSueno => 'Noites de sono';

  @override
  String get previoDiasVb => 'Dias com bexiga/intestino';

  @override
  String previoDeN(String a, String b) {
    return '$a de $b';
  }

  @override
  String get masDiario => 'Diário';

  @override
  String get masDiarioSub => 'Uma nota livre por dia, à sua maneira';

  @override
  String get masSuenoSub => 'Quando se deita e se levanta, e os despertares';

  @override
  String get masFatigaSub => 'Questionário breve sobre o impacto da fadiga';

  @override
  String get masPddsSub => 'Autoavaliação da sua incapacidade, de 0 a 8';

  @override
  String get masVbSub => 'Problemas urinários e intestinais, com discrição';

  @override
  String get masCaidasSub => 'Anote quedas e tropeções, e se houve lesão';

  @override
  String get masDolorSub => 'Marque na silhueta onde e quanto dói';

  @override
  String get masMedicacion => 'Medicação';

  @override
  String get masMedicacionSub => 'Tratamentos, tomas e lembrete';

  @override
  String get masInyeccion => 'Injeção';

  @override
  String get masInyeccionSub => 'Rotação do local da picada';

  @override
  String get masCitas => 'Consultas médicas';

  @override
  String get masCitasSub => 'Próximas visitas, com aviso e calendário';

  @override
  String get masPreguntas => 'Perguntas para a consulta';

  @override
  String get masPreguntasSub =>
      'Anote dúvidas e marque-as quando lhe responderem';

  @override
  String get masEquipo => 'Equipa de cuidados';

  @override
  String get masEquipoSub => 'Os seus contactos, com botão de chamada';

  @override
  String get masUrgencias => 'Cartão de urgência';

  @override
  String get masUrgenciasSub => 'O essencial para mostrar nas urgências';

  @override
  String get masAsociaciones => 'Associações';

  @override
  String get masAsociacionesSub =>
      'Associações de EM em Espanha, com chamada e web';

  @override
  String get masAjustesSub => 'Lembrete, os seus dados e acerca de';

  @override
  String get guardar => 'Guardar';

  @override
  String get intensidadNo => 'Não';

  @override
  String get intensidadLeve => 'Leve';

  @override
  String get intensidadMod => 'Mod.';

  @override
  String get intensidadInt => 'Int.';

  @override
  String get catNeuroMotor => 'Neurológico e motor';

  @override
  String get catVision => 'Visão';

  @override
  String get catCognicion => 'Cognição';

  @override
  String get catHabla => 'Fala e deglutição';

  @override
  String get catVejigaIntimidad => 'Bexiga, intestino e intimidade';

  @override
  String get catEnergiaCalor => 'Energia e calor';

  @override
  String get sintHormigueo => 'Formigueiro ou dormência';

  @override
  String get sintEspasticidad => 'Espasticidade ou rigidez';

  @override
  String get sintDebilidad => 'Fraqueza muscular';

  @override
  String get sintTemblor => 'Tremor';

  @override
  String get sintCoordinacion => 'Falta de coordenação (ataxia)';

  @override
  String get sintEquilibrio => 'Problemas de equilíbrio';

  @override
  String get sintVertigo => 'Vertigem ou tontura';

  @override
  String get sintDolor => 'Dor neuropática';

  @override
  String get sintAbrazo => 'Abraço da EM (aperto no tronco)';

  @override
  String get sintVisionBorrosa => 'Visão turva';

  @override
  String get sintVisionDoble => 'Visão dupla';

  @override
  String get sintNeuritis => 'Dor ou perda de visão num olho';

  @override
  String get sintNiebla => 'Névoa mental (concentração ou memória)';

  @override
  String get sintHabla => 'Dificuldade em falar';

  @override
  String get sintTragar => 'Dificuldade em engolir';

  @override
  String get sintVejiga => 'Problemas de bexiga (urgência ou frequência)';

  @override
  String get sintIntestino => 'Obstipação ou problemas intestinais';

  @override
  String get sintSexual => 'Problemas de intimidade ou sexuais';

  @override
  String get sintSueno => 'Má qualidade do sono';

  @override
  String get sintCalor => 'Sensibilidade ao calor';

  @override
  String get broteTitulo => 'Registar um surto';

  @override
  String get broteDesencadenante => 'Há febre, infeção ou calor/exercício?';

  @override
  String get broteDesencadenanteSub => 'Fatores de pseudossurto';

  @override
  String get broteMayor24h => 'Dura mais de 24 horas?';

  @override
  String get broteSintomaNuevo => 'É um sintoma novo ou que piora?';

  @override
  String get broteNotaLabel => 'Nota (opcional)';

  @override
  String get broteNotaHint => 'Que sintoma, desde quando…';

  @override
  String get broteGuardar => 'Guardar surto';

  @override
  String get broteCatBrote => 'Possível surto';

  @override
  String get broteCatPseudobrote => 'Possível pseudossurto';

  @override
  String get broteCatVigilar => 'Em observação';

  @override
  String get broteTituloBrote => 'Compatível com um surto';

  @override
  String get broteTituloPseudobrote => 'Pode ser um pseudossurto';

  @override
  String get broteTituloVigilar => 'Ainda é cedo para saber';

  @override
  String get broteConsejoBrote =>
      'Um sintoma novo ou que piora, com mais de 24 horas e sem um fator desencadeante claro (febre, infeção, calor…), encaixa no padrão de um surto. Contacte em breve o seu neurologista ou o enfermeiro de EM.';

  @override
  String get broteConsejoPseudobrote =>
      'Um fator desencadeante como a febre, uma infeção (muitas vezes urinária), o calor ou o exercício (fenómeno de Uhthoff) pode piorar os seus sintomas sem que haja dano novo. Corrija a causa: trate a infeção, refresque-se, hidrate-se e descanse. Importante: ter um fator desencadeante não exclui um surto real; se o sintoma for intenso, novo ou não melhorar depois de corrigida a causa, ligue à sua equipa de EM.';

  @override
  String get broteConsejoVigilar =>
      'Anote como evolui. Se um sintoma novo ou que piora durar mais de 24 horas sem um fator desencadeante claro, trate-o como um possível surto e ligue ao seu neurologista. Se surgir de forma muito brusca ou for grave, não espere.';

  @override
  String get broteAviso =>
      'Isto é orientação, não um diagnóstico. Perante sinais graves ou de aparecimento muito brusco (perda de visão, fraqueza intensa, dificuldade em falar, engolir ou andar, problemas de equilíbrio), procure atenção médica urgente.';

  @override
  String get pddsTitulo => 'Incapacidade (PDDS)';

  @override
  String get pddsEvolucion => 'Evolução (0–8)';

  @override
  String get pddsEvolucionPie =>
      'Quanto maior o número, maior a incapacidade. Da mais antiga (à esquerda) à mais recente.';

  @override
  String get pddsFabLabel => 'Registar nível';

  @override
  String get pddsTarjetaTitulo => 'Nível de incapacidade (PDDS)';

  @override
  String get pddsVacio =>
      'Uma autoavaliação da sua incapacidade em 9 níveis, de 0 (normal) a 8 (acamado). Útil para mostrar a sua evolução ao neurologista; não substitui a avaliação dele.';

  @override
  String pddsUltimoPie(String fecha) {
    return 'Último: $fecha. Quanto maior o número, maior a incapacidade.';
  }

  @override
  String get pddsSelectorTitulo => 'Nível PDDS';

  @override
  String get pddsPregunta => 'Qual descreve melhor a sua situação hoje?';

  @override
  String get pddsNivel0 => 'Normal';

  @override
  String get pddsNivel1 => 'Incapacidade ligeira';

  @override
  String get pddsNivel2 => 'Incapacidade moderada';

  @override
  String get pddsNivel3 => 'Dificuldade em andar';

  @override
  String get pddsNivel4 => 'Bengala ocasional';

  @override
  String get pddsNivel5 => 'Bengala constante';

  @override
  String get pddsNivel6 => 'Apoio dos dois lados';

  @override
  String get pddsNivel7 => 'Cadeira de rodas';

  @override
  String get pddsNivel8 => 'Acamado';

  @override
  String get pddsDesc0 =>
      'Sem sintomas, ou apenas incómodos ligeiros (por exemplo, sensitivos) que não limitam a minha atividade.';

  @override
  String get pddsDesc1 =>
      'Tenho alguns sintomas de EM, mas não limitam a minha atividade.';

  @override
  String get pddsDesc2 =>
      'Os sintomas limitam algumas atividades, mas ando sem problema.';

  @override
  String get pddsDesc3 =>
      'A EM dificulta-me andar, mas ainda não preciso de bengala nem de apoio.';

  @override
  String get pddsDesc4 =>
      'Uso bengala ou apoio para andar, sobretudo fora de casa ou em distâncias longas.';

  @override
  String get pddsDesc5 =>
      'Preciso de bengala ou apoio para quase tudo, também em distâncias curtas.';

  @override
  String get pddsDesc6 =>
      'Preciso de apoio dos dois lados (duas bengalas, canadianas ou andarilho) para andar.';

  @override
  String get pddsDesc7 =>
      'Desloco-me sobretudo em cadeira de rodas ou scooter; só dou alguns passos.';

  @override
  String get pddsDesc8 => 'Passo a maior parte do dia na cama.';

  @override
  String get fatigaMfisTitulo => 'Fadiga (MFIS-5)';

  @override
  String get mfisEvolucion => 'Evolução (0–20)';

  @override
  String get mfisEvolucionPie =>
      'Quanto maior o número, maior o impacto da fadiga. Da mais antiga (à esquerda) à mais recente.';

  @override
  String get mfisFabLabel => 'Preencher questionário';

  @override
  String get mfisTarjetaTitulo => 'Impacto da fadiga (MFIS-5)';

  @override
  String get mfisVacio =>
      'Um questionário de 5 perguntas sobre como a fadiga o afetou nas últimas 4 semanas. Útil para mostrar a sua evolução ao neurologista.';

  @override
  String mfisUltimoPie(String fecha) {
    return 'Último: $fecha. Quanto maior o número, maior o impacto.';
  }

  @override
  String get mfisEnunciado =>
      'Devido à sua fadiga nas últimas 4 semanas, com que frequência…';

  @override
  String get mfisEscala => '0 = Nunca · 4 = Quase sempre';

  @override
  String mfisTotal(int total) {
    return 'Total: $total/20';
  }

  @override
  String get mfisItem0 => 'esteve menos alerta?';

  @override
  String get mfisItem1 =>
      'a sua capacidade de fazer coisas fora de casa ficou limitada?';

  @override
  String get mfisItem2 =>
      'teve dificuldade em manter o esforço físico durante períodos longos?';

  @override
  String get mfisItem3 =>
      'ficou menos capaz de concluir tarefas que exigem esforço físico?';

  @override
  String get mfisItem4 => 'teve dificuldade em concentrar-se?';

  @override
  String get mfisResp0 => 'Nunca';

  @override
  String get mfisResp1 => 'Poucas vezes';

  @override
  String get mfisResp2 => 'Às vezes';

  @override
  String get mfisResp3 => 'Muitas vezes';

  @override
  String get mfisResp4 => 'Quase sempre';

  @override
  String get notaOpcional => 'Nota (opcional)';

  @override
  String get eliminar => 'Eliminar';

  @override
  String get campoFecha => 'Data';

  @override
  String get caidasTitulo => 'Quedas';

  @override
  String get caidasVacio =>
      'Ainda não registou nenhuma queda. Toque em «Registar queda» quando acontecer; manter a contagem ajuda o seu neurologista a avaliar o risco.';

  @override
  String get caidasFab => 'Registar queda';

  @override
  String get caidasResumenTitulo => 'Quedas registadas';

  @override
  String caidasResumenPie(int total) {
    return 'nos últimos 90 dias ($total no total).';
  }

  @override
  String get caidasLesion => 'Lesão';

  @override
  String get caidasEditar => 'Editar queda';

  @override
  String get caidasNueva => 'Nova queda';

  @override
  String get caidasQuePaso => 'O que aconteceu?';

  @override
  String get caidasSinEspecificar => 'Não especificado';

  @override
  String get caidasHuboLesion => 'Houve lesão?';

  @override
  String get caidasHuboLesionSub => 'Pancada, ferida, fratura…';

  @override
  String get caidasNotaHint => 'p. ex. no duche, ao levantar-me da cama';

  @override
  String get caidaEquilibrio => 'Perda de equilíbrio';

  @override
  String get caidaPierna => 'Falha ou fraqueza numa perna';

  @override
  String get caidaTropiezo => 'Tropeço num obstáculo';

  @override
  String get caidaMareo => 'Tontura ou vertigem';

  @override
  String get caidaFatiga => 'Cansaço ou fraqueza';

  @override
  String get caidaOtro => 'Outra causa';

  @override
  String get vbTitulo => 'Bexiga e intestino';

  @override
  String get vbVejiga => 'Bexiga';

  @override
  String get vbIntestino => 'Intestino';

  @override
  String get vbAyuda =>
      'Marque como correram hoje. A sua equipa de EM verá no relatório se o incluir.';

  @override
  String get vbNotaHint => 'p. ex. urgência, perdas, obstipação';

  @override
  String get vbEscala0 => 'Sem incómodos';

  @override
  String get vbEscala1 => 'Ligeiro';

  @override
  String get vbEscala2 => 'Moderado';

  @override
  String get vbEscala3 => 'Marcado';

  @override
  String get accionLlamar => 'Ligar';

  @override
  String get editar => 'Editar';

  @override
  String get anadir => 'Adicionar';

  @override
  String get errAbrirMarcador => 'Não foi possível abrir o marcador.';

  @override
  String get errAbrirEnlace => 'Não foi possível abrir a ligação.';

  @override
  String get equipoTitulo => 'Equipa de cuidados';

  @override
  String get equipoVacioTitulo => 'A sua equipa, à mão';

  @override
  String get equipoVacioCuerpo =>
      'Toque em «Adicionar» para ter à mão o seu neurologista, o enfermeiro de EM ou o hospital, com botão para ligar.';

  @override
  String get equipoEditar => 'Editar contacto';

  @override
  String get equipoNuevo => 'Novo contacto';

  @override
  String get equipoNombreVacio => 'Escreva o nome do contacto';

  @override
  String get equipoNombre => 'Nome';

  @override
  String get equipoRol => 'Função (opcional)';

  @override
  String get equipoRolHint => 'p. ex. Neurologista · Enfermagem de EM';

  @override
  String get equipoTelefono => 'Telefone (opcional)';

  @override
  String get equipoNotaHint => 'p. ex. hospital, horário, n.º de processo';

  @override
  String get asocTitulo => 'Associações';

  @override
  String get asocBuscar => 'Procurar por nome ou local';

  @override
  String get asocIntro =>
      'Associações de esclerose múltipla em Espanha. Oferecem apoio, reabilitação e informação. Fonte: Esclerosis Múltiple España.';

  @override
  String get asocWeb => 'Site';

  @override
  String asocVacio(String busqueda) {
    return 'Nenhuma associação corresponde a «$busqueda».';
  }

  @override
  String get diarioTitulo => 'Diário';

  @override
  String get diarioEscribirHoy => 'Escrever hoje';

  @override
  String get diarioEditarHoy => 'Editar hoje';

  @override
  String get diarioVacioTitulo => 'O seu diário, à sua maneira';

  @override
  String get diarioVacioCuerpo =>
      'Escreva como correu o dia com as suas palavras: o que notou, como lhe caiu a medicação ou qualquer coisa que não cabe no check-in. É só para si.';

  @override
  String get diarioHint => 'Escreva como correu o dia…';

  @override
  String get pregTitulo => 'Perguntas para a consulta';

  @override
  String pregPendientes(int n) {
    return 'Pendentes · $n';
  }

  @override
  String get pregResueltas => 'Resolvidas';

  @override
  String get pregMarcarPendiente => 'Marcar como pendente';

  @override
  String get pregMarcarResuelta => 'Marcar como resolvida';

  @override
  String get pregVacioTitulo => 'O que quiser perguntar';

  @override
  String get pregVacioCuerpo =>
      'Aponte aqui as dúvidas que surjam entre visitas e marque-as como resolvidas quando lhe responderem. Assim não chega à consulta sem elas.';

  @override
  String get pregEditar => 'Editar pergunta';

  @override
  String get pregNueva => 'Nova pergunta';

  @override
  String get pregVacia => 'Escreva a pergunta';

  @override
  String get pregLabel => 'Pergunta';

  @override
  String get pregHint => 'p. ex. O cansaço das tardes é normal?';

  @override
  String get campoNombre => 'Nome';

  @override
  String get medTitulo => 'Medicação';

  @override
  String get medVacioTitulo => 'Ainda sem medicamentos';

  @override
  String get medVacioCuerpo =>
      'Toque em «Adicionar» para registar a sua TMD, esteroides ou sintomáticos e acompanhar a adesão.';

  @override
  String get medEditar => 'Editar medicamento';

  @override
  String get medNuevo => 'Novo medicamento';

  @override
  String get medNombreVacio => 'Escreva o nome do medicamento';

  @override
  String get medTipo => 'Tipo';

  @override
  String get medDosis => 'Dose (opcional)';

  @override
  String get medDosisHint => 'p. ex. 20 mg';

  @override
  String get medPauta => 'Posologia (opcional)';

  @override
  String get medPautaHint => 'p. ex. 1 por dia · injeção semanal';

  @override
  String get medTipoTme => 'TMD';

  @override
  String get medTipoEsteroide => 'Esteroide';

  @override
  String get medTipoSintomatico => 'Sintomático';

  @override
  String get citasTitulo => 'Consultas médicas';

  @override
  String get citasSinCalendario => 'Não foi encontrada uma app de calendário.';

  @override
  String get citasProximas => 'Próximas';

  @override
  String get citasPasadas => 'Passadas';

  @override
  String get citasAlCalendario => 'Adicionar ao calendário';

  @override
  String get citasVacioTitulo => 'As suas próximas consultas';

  @override
  String get citasVacioCuerpo =>
      'Toque em «Adicionar» para apontar uma visita e receber um aviso no dia anterior. Depois pode adicioná-la ao seu calendário com um toque.';

  @override
  String get citasEditar => 'Editar consulta';

  @override
  String get citasNueva => 'Nova consulta';

  @override
  String get citasTituloVacio => 'Escreva para que é a consulta';

  @override
  String get citasPara => 'Para quê';

  @override
  String get citasParaHint => 'p. ex. Neurologia · Ressonância · Reabilitação';

  @override
  String get citasLugar => 'Local (opcional)';

  @override
  String get citasLugarHint => 'p. ex. Hospital · gabinete 3';

  @override
  String get citasNotaHint => 'p. ex. levar relatórios, ir em jejum';

  @override
  String citasAvisoTitulo(String titulo) {
    return 'Consulta: $titulo';
  }

  @override
  String get suenoTitulo => 'Sono';

  @override
  String get suenoAMano => 'Manual';

  @override
  String get suenoEstaNoche => 'Esta noite';

  @override
  String get suenoMeAcoste => 'Deitei-me';

  @override
  String get suenoMeLevante => 'Levantei-me';

  @override
  String suenoHasDormido(String dur) {
    return 'Dormiu $dur';
  }

  @override
  String get suenoVoyDormir => 'Vou dormir';

  @override
  String get suenoMeLevanto => 'Levanto-me';

  @override
  String get suenoDespertares => 'Despertares';

  @override
  String get suenoUnoMenos => 'Menos um';

  @override
  String get suenoUnoMas => 'Mais um';

  @override
  String get suenoEditarHoras => 'Editar as horas à mão';

  @override
  String get suenoHorasDormidas => 'Horas dormidas';

  @override
  String suenoNNoches(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n noites',
      one: '1 noite',
    );
    return '$_temp0';
  }

  @override
  String suenoMediaPie(String dur) {
    return 'Média $dur · da noite mais antiga (esquerda) a hoje (direita)';
  }

  @override
  String suenoAcosteALas(String hora) {
    return 'Deitei-me às $hora';
  }

  @override
  String get suenoSinHoras => 'Sem horas';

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
  String get suenoEditorTitulo => 'Horas de sono';

  @override
  String get suenoNocheDel => 'Noite de';

  @override
  String get suenoDiaSiguiente => 'do dia seguinte';

  @override
  String suenoDormirias(String dur) {
    return 'Dormiria $dur';
  }

  @override
  String get calBueno => 'Bom descanso';

  @override
  String get calAceptable => 'Descanso aceitável';

  @override
  String get calJusto => 'Descanso justo';

  @override
  String get calMalo => 'Mau descanso';

  @override
  String get aMano => 'Manual';

  @override
  String get inyTitulo => 'Injeção';

  @override
  String inyRegistrada(String sitio) {
    return 'Injeção registada: $sitio';
  }

  @override
  String get inyZonas => 'Zonas';

  @override
  String get inySugerida => 'Próxima zona sugerida';

  @override
  String get inySugeridaPie => 'A que há mais tempo não usa.';

  @override
  String get inyRegistrarHoy => 'Registar hoje aqui';

  @override
  String inyUltimaVez(String x) {
    return 'Última vez: $x';
  }

  @override
  String get inyRegistrar => 'Registar';

  @override
  String get inyEditar => 'Editar injeção';

  @override
  String get inyNueva => 'Nova injeção';

  @override
  String get inyZona => 'Zona';

  @override
  String get inyNotaHint => 'p. ex. incómodo, vermelhidão';

  @override
  String get inyNunca => 'nunca';

  @override
  String get inyHoy => 'hoje';

  @override
  String get inyAyer => 'ontem';

  @override
  String inyHaceDias(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'há $n dias',
      one: 'há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String get inyMusloIzq => 'Coxa esquerda';

  @override
  String get inyMusloDer => 'Coxa direita';

  @override
  String get inyAbdomenIzq => 'Abdómen esquerdo';

  @override
  String get inyAbdomenDer => 'Abdómen direito';

  @override
  String get inyBrazoIzq => 'Braço esquerdo';

  @override
  String get inyBrazoDer => 'Braço direito';

  @override
  String get inyGluteoIzq => 'Nádega esquerda';

  @override
  String get inyGluteoDer => 'Nádega direita';

  @override
  String get campoTelefono => 'Telefone';

  @override
  String get urgTitulo => 'Cartão de emergência';

  @override
  String get urgPdfError => 'Não foi possível gerar o PDF.';

  @override
  String get urgAyuda =>
      'Mostre-o nas urgências ou partilhe-o em PDF para imprimir. São os dados que fornece; não substituem o seu processo clínico.';

  @override
  String get urgGenerando => 'A gerar…';

  @override
  String get urgCompartir => 'Partilhar PDF';

  @override
  String get urgVacioTitulo => 'Ainda não preencheu o cartão';

  @override
  String get urgVacioCuerpo =>
      'Aponte o seu diagnóstico, alergias, grupo sanguíneo, avisos e um contacto. O tratamento é retirado apenas da sua medicação.';

  @override
  String get urgRellenar => 'Preencher';

  @override
  String get urgSubcabecera => 'Pessoa com esclerose múltipla (EM)';

  @override
  String get urgAvisos => 'Avisos importantes';

  @override
  String get urgDiagnostico => 'Diagnóstico';

  @override
  String get urgGrupo => 'Grupo sanguíneo';

  @override
  String get urgAlergias => 'Alergias';

  @override
  String get urgTratamiento => 'Tratamento atual';

  @override
  String get urgContacto => 'Contacto de emergência';

  @override
  String get urgEmDefault => 'Esclerose múltipla';

  @override
  String get urgDiagLabel => 'Diagnóstico / tipo de EM';

  @override
  String get urgDiagHint => 'p. ex. EM surto-remissão';

  @override
  String get urgAlergiasHint => 'medicamentos, látex… ou «nenhuma conhecida»';

  @override
  String get urgAvisosHint => 'p. ex. em tratamento imunossupressor';

  @override
  String get urgDelEquipo => 'Da equipa';

  @override
  String get urgSinContactos => 'Não tem contactos na sua equipa.';

  @override
  String get dolorTitulo => 'Mapa da dor';

  @override
  String get dolorElegirDia => 'Escolher dia';

  @override
  String dolorDia(String fecha) {
    return 'Dia: $fecha';
  }

  @override
  String dolorDiaHoy(String fecha) {
    return 'Dia: $fecha (hoje)';
  }

  @override
  String dolorInstruccion(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zonas marcadas',
      one: '1 zona marcada',
    );
    return 'Toque numa zona para marcar dor; cada toque aumenta a intensidade e volta a zero. $_temp0.';
  }

  @override
  String get dolorFrente => 'Frente';

  @override
  String get dolorEspalda => 'Costas';

  @override
  String get dolorDiasConDolor => 'Dias com dor';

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
  String get escDolor0 => 'Sem dor';

  @override
  String get escDolor1 => 'Ligeira';

  @override
  String get escDolor2 => 'Moderada';

  @override
  String get escDolor3 => 'Intensa';

  @override
  String get zdCabeza => 'Cabeça';

  @override
  String get zdCuello => 'Pescoço';

  @override
  String get zdHombroIzq => 'Ombro esquerdo';

  @override
  String get zdHombroDer => 'Ombro direito';

  @override
  String get zdPecho => 'Peito';

  @override
  String get zdBrazoIzq => 'Braço esquerdo';

  @override
  String get zdBrazoDer => 'Braço direito';

  @override
  String get zdAbdomen => 'Abdómen';

  @override
  String get zdManoIzq => 'Mão esquerda';

  @override
  String get zdManoDer => 'Mão direita';

  @override
  String get zdMusloIzq => 'Coxa esquerda';

  @override
  String get zdMusloDer => 'Coxa direita';

  @override
  String get zdRodillaIzq => 'Joelho esquerdo';

  @override
  String get zdRodillaDer => 'Joelho direito';

  @override
  String get zdPiernaIzq => 'Perna esquerda';

  @override
  String get zdPiernaDer => 'Perna direita';

  @override
  String get zdPieIzq => 'Pé esquerdo';

  @override
  String get zdPieDer => 'Pé direito';

  @override
  String get zdNuca => 'Nuca';

  @override
  String get zdEspaldaAlta => 'Parte alta das costas';

  @override
  String get zdEspaldaMedia => 'Meio das costas';

  @override
  String get zdLumbar => 'Zona lombar';

  @override
  String get zdGluteoIzq => 'Nádega esquerda';

  @override
  String get zdGluteoDer => 'Nádega direita';

  @override
  String get zdGemeloIzq => 'Gémeo esquerdo';

  @override
  String get zdGemeloDer => 'Gémeo direito';

  @override
  String get pdfSinDatos => 'sem dados';

  @override
  String get pdfInfDocTitulo => 'Diario EM — Relatório para neurologia';

  @override
  String pdfInfSubject(Object desde, Object hasta) {
    return 'Resumo do período de $desde a $hasta';
  }

  @override
  String pdfInfPie(Object pagina, Object total) {
    return 'Gerado pelo titular com Diario EM · Página $pagina de $total';
  }

  @override
  String get pdfInfEncTitulo => 'Relatório para neurologia';

  @override
  String pdfInfPeriodo(Object desde, Object hasta, Object n) {
    return 'Período de $desde a $hasta ($n dias)';
  }

  @override
  String pdfInfGenerado(Object fecha) {
    return 'Gerado a $fecha';
  }

  @override
  String get pdfInfSinRegistros => 'Sem registos no período.';

  @override
  String get pdfInfAviso =>
      'Estes dados são registados pela própria pessoa para acompanhar o seu dia a dia; não são um diagnóstico nem substituem a avaliação médica. Servem para acompanhar a consulta com a equipa de EM.';

  @override
  String get pdfInfResumen => 'Resumo do período';

  @override
  String pdfInfDiasCheckin(Object a, Object b) {
    return 'Dias com check-in: $a de $b';
  }

  @override
  String pdfInfAnimoMedio(Object x) {
    return 'Humor médio: $x';
  }

  @override
  String pdfInfFatigaMedia(Object x) {
    return 'Fadiga média: $x';
  }

  @override
  String pdfInfMedia(Object etq, Object max, Object v) {
    return '$v de $max ($etq)';
  }

  @override
  String get pdfInfSintomas => 'Sintomas';

  @override
  String get pdfInfColSintoma => 'Sintoma';

  @override
  String get pdfInfColDias => 'Dias';

  @override
  String get pdfInfColIntensidad => 'Intensidade média (de 3)';

  @override
  String pdfInfDolorDias(Object n) {
    return 'Dias com dor registada: $n';
  }

  @override
  String get pdfInfColZona => 'Zona';

  @override
  String get pdfInfBrotes => 'Possíveis surtos registados';

  @override
  String get pdfInfColFecha => 'Data';

  @override
  String get pdfInfColTriaje => 'Triagem';

  @override
  String get pdfInfColDetalles => 'Detalhes';

  @override
  String get pdfInfBrDesencadenante => 'com fator desencadeante (febre/calor…)';

  @override
  String get pdfInfBr24h => 'mais de 24 h';

  @override
  String get pdfInfBrNuevo => 'sintoma novo ou pior';

  @override
  String pdfInfCaidasReg(Object total) {
    return 'Quedas registadas: $total';
  }

  @override
  String pdfInfCaidasEnDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias dias distintos',
      one: '1 dia distinto',
    );
    return ' em $_temp0';
  }

  @override
  String pdfInfCaidasLesion(Object n) {
    return 'Com lesão: $n';
  }

  @override
  String get pdfInfAdherencia => 'Medicação e adesão';

  @override
  String get pdfInfColMed => 'Medicamento';

  @override
  String get pdfInfColTipo => 'Tipo';

  @override
  String get pdfInfColDiasToma => 'Dias com toma';

  @override
  String pdfInfAdhDias(Object a, Object b) {
    return '$a de $b';
  }

  @override
  String pdfInfSuenoNoches(Object n) {
    return 'Noites registadas: $n';
  }

  @override
  String pdfInfSuenoDuracion(Object x) {
    return 'Duração média: $x';
  }

  @override
  String pdfInfSuenoDespertares(Object x) {
    return 'Despertares médios por noite: $x';
  }

  @override
  String pdfInfSuenoValoracion(Object etq) {
    return 'Avaliação média: $etq';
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
    return 'Questionários no período: $n';
  }

  @override
  String get pdfInfFatNota =>
      'Quanto maior a pontuação, maior o impacto da fadiga (0–20).';

  @override
  String get pdfInfPddsTitulo => 'Incapacidade (PDDS, autoavaliação)';

  @override
  String pdfInfPddsUltimo(Object etq, Object n) {
    return 'Último nível: $n de 8 — $etq';
  }

  @override
  String pdfInfPddsRegistros(Object n) {
    return 'Registos no período: $n';
  }

  @override
  String get pdfInfPddsNota =>
      'Escala de autoavaliação (0 normal … 8 acamado); orientativa, não substitui a EDSS da consulta.';

  @override
  String pdfInfVbDias(Object n) {
    return 'Dias registados: $n';
  }

  @override
  String pdfInfVbSin(Object nombre) {
    return '$nombre: sem incómodos registados';
  }

  @override
  String pdfInfVbCon(String nombre, int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: '$dias dias',
      one: '1 dia',
    );
    return '$nombre: incómodos em $_temp0';
  }

  @override
  String pdfInfVbMedia(Object media) {
    return ', intensidade média $media de 3';
  }

  @override
  String get pdfUrgDocTitulo => 'Diario EM — Cartão de emergência';

  @override
  String get pdfUrgDocSubject => 'Cartão de emergência (esclerose múltipla)';

  @override
  String get pdfUrgPie =>
      'Dados fornecidos pela própria pessoa com Diario EM. Não substituem o processo clínico; confirme-os com a equipa médica assim que possível.';

  @override
  String pdfUrgActualizada(Object fecha) {
    return 'Atualizado a $fecha';
  }
}
