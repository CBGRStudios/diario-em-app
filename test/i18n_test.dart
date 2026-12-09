// i18n (SPEC §5.9/§10): la infraestructura de localización resuelve las cadenas
// del piloto en cada idioma, y la preferencia de idioma se guarda y se recupera.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/informe.dart';
import 'package:diario_em/data/sueno.dart';
import 'package:diario_em/l10n/app_localizations.dart';
import 'package:diario_em/l10n/etiquetas.dart';
import 'package:diario_em/pdf/informe_pdf.dart';
import 'package:diario_em/ui/apariencia.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('las cadenas del piloto resuelven en cada idioma',
      (WidgetTester tester) async {
    Future<AppLocalizations> cargar(Locale locale) async {
      late AppLocalizations l;
      await tester.pumpWidget(MaterialApp(
        locale: locale,
        localizationsDelegates: delegadosL10n,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(builder: (context) {
          l = AppLocalizations.of(context)!;
          return const SizedBox();
        }),
      ));
      return l;
    }

    expect((await cargar(const Locale('es'))).navHoy, 'Hoy');
    expect((await cargar(const Locale('en'))).navHoy, 'Today');
    expect((await cargar(const Locale('fr'))).navHoy, "Aujourd'hui");
    expect((await cargar(const Locale('de'))).navHoy, 'Heute');
    expect((await cargar(const Locale('it'))).navHoy, 'Oggi');
    expect((await cargar(const Locale('pt'))).navHoy, 'Hoje');

    // Una clave distinta, para no depender solo de navHoy.
    expect((await cargar(const Locale('en'))).ajustesIdioma, 'Language');
    expect((await cargar(const Locale('de'))).navInforme, 'Bericht');

    // Tanda «Hoy»: cadenas simples, plural y placeholders.
    final es = await cargar(const Locale('es'));
    expect(es.hoyHacerCheckin, 'Hacer el check-in');
    expect(es.hoySintomasRegistrados(1), '1 registrado');
    expect(es.hoySintomasRegistrados(2), '2 registrados');
    expect(es.hoyRacha(1), 'Racha de 1 día');
    expect(es.hoyRacha(3), 'Racha de 3 días');
    final en = await cargar(const Locale('en'));
    expect(en.hoyPatronesSegun('Strong', 21),
        'Strong relationship, based on 21 days.');

    // Tanda «Ajustes».
    expect(en.ajustesTitulo, 'Settings');
    expect(en.acercaVersion('1.0.0'), 'Diario EM · version 1.0.0');
    expect((await cargar(const Locale('de'))).borrarTodo, 'Alles löschen');
    expect((await cargar(const Locale('pt'))).apoyarBoton, 'Oferecer um café');

    // Tanda «datos» (check-in) e «Historial».
    expect(es.animoBien, 'Bien');
    expect((await cargar(const Locale('en'))).fatigaMucha, 'High');
    expect(en.rango6meses, '6 months');
    expect(en.histNSintomas(1), '1 symptom');
    expect(en.histNSintomas(4), '4 symptoms');
    expect((await cargar(const Locale('fr'))).histBrotes, 'Poussées');

    // Tanda «Informe».
    expect(en.informeGenerar, 'Generate PDF and share');
    expect(en.previoDeN('3', '30'), '3 of 30');
    expect(en.informePreguntasPendientes(1), '1 pending, at the end');
    expect((await cargar(const Locale('de'))).mapaDolor, 'Schmerzkarte');

    // Tanda «Más».
    expect(en.masUrgencias, 'Emergency card');
    expect((await cargar(const Locale('pt'))).masEquipo, 'Equipa de cuidados');

    // Tanda «síntomas» (catálogo).
    expect(sintomaL10n(en, 'niebla'), 'Brain fog (concentration or memory)');
    expect(sintomaL10n(en, 'clave_desconocida'), 'clave_desconocida');
    expect(categoriaSintomasL10n(en, 'Visión'), 'Vision');
    expect(intensidadL10n(en, 2), 'Mod.');
    expect((await cargar(const Locale('de'))).guardar, 'Speichern');

    // Tanda «brote» (triaje por categoría estable).
    expect(en.broteTitulo, 'Log a relapse');
    expect(broteTituloL10n(en, 'brote'), 'Looks like a relapse');
    expect(broteTituloL10n(en, 'pseudobrote'), 'It could be a pseudo-relapse');
    expect(broteTituloL10n(en, 'vigilar'), 'Too soon to tell');
    expect(categoriaBroteL10n(en, 'pseudobrote'), 'Possible pseudo-relapse');
    expect(categoriaBroteL10n(en, 'clave_desconocida'), 'clave_desconocida');
    expect(broteConsejoL10n(en, 'brote'),
        contains('fits the pattern of a relapse'));
    expect((await cargar(const Locale('fr'))).broteGuardar,
        'Enregistrer la poussée');

    // Tanda «escalas» (PDDS y MFIS-5, resolutores por índice estable).
    expect(en.pddsTitulo, 'Disability (PDDS)');
    expect(pddsEtiquetaL10n(en, 0), 'Normal');
    expect(pddsEtiquetaL10n(en, 8), 'Bedridden');
    expect(pddsEtiquetaL10n(en, 99), 'Bedridden'); // clamp
    expect(pddsDescripcionL10n(en, 7), contains('wheelchair'));
    expect(en.pddsUltimoPie('Dec 7'), 'Latest: Dec 7. '
        'The higher the number, the greater the disability.');
    expect(en.fatigaMfisTitulo, 'Fatigue (MFIS-5)');
    expect(mfisItemL10n(en, 4), 'have you had trouble concentrating?');
    expect(mfisRespuestaL10n(en, 0), 'Never');
    expect(mfisRespuestaL10n(en, 4), 'Almost always');
    expect(en.mfisTotal(12), 'Total: 12/20');
    expect(en.eliminar, 'Delete');
    expect(en.notaOpcional, 'Note (optional)');
    expect((await cargar(const Locale('de'))).pddsFabLabel, 'Stufe erfassen');
    expect((await cargar(const Locale('it'))).mfisFabLabel,
        'Compila il questionario');

    // Tanda «registros» (caídas y vejiga/intestino).
    expect(en.caidasTitulo, 'Falls');
    expect(en.caidasResumenPie(3), 'in the last 90 days (3 in total).');
    expect(circunstanciaCaidaL10n(en, null), 'Unspecified');
    expect(circunstanciaCaidaL10n(en, 'equilibrio'), 'Loss of balance');
    expect(circunstanciaCaidaL10n(en, 'xxx'), 'xxx');
    expect(en.vbTitulo, 'Bladder and bowel');
    expect(escalaVbL10n(en, 0), 'No problems');
    expect(escalaVbL10n(en, 3), 'Marked');
    expect(en.campoFecha, 'Date');
    expect((await cargar(const Locale('fr'))).caidasFab,
        'Enregistrer une chute');
    expect((await cargar(const Locale('pt'))).vbIntestino, 'Intestino');

    // Tanda «equipo y asociaciones».
    expect(en.equipoTitulo, 'Care team');
    expect(en.accionLlamar, 'Call');
    expect(en.anadir, 'Add');
    expect(en.editar, 'Edit');
    expect(en.asocTitulo, 'Associations');
    expect(en.asocVacio('Madrid'), 'No association matches “Madrid”.');
    expect((await cargar(const Locale('de'))).equipoTitulo, 'Behandlungsteam');
    expect((await cargar(const Locale('pt'))).equipoTitulo,
        'Equipa de cuidados');

    // Tanda «diario y preguntas».
    expect(en.diarioTitulo, 'Journal');
    expect(en.diarioEditarHoy, 'Edit today');
    expect(en.pregTitulo, 'Questions for your appointment');
    expect(en.pregPendientes(1), 'Pending · 1');
    expect(en.pregPendientes(3), 'Pending · 3');
    expect(en.pregResueltas, 'Answered');
    expect((await cargar(const Locale('de'))).diarioTitulo, 'Tagebuch');
    expect((await cargar(const Locale('fr'))).pregNueva, 'Nouvelle question');

    // Tanda «medicación».
    expect(en.medTitulo, 'Medication');
    expect(tipoMedL10n(en, 'tme'), 'DMT');
    expect(tipoMedL10n(en, 'esteroide'), 'Steroid');
    expect(tipoMedL10n(en, 'sintomatico'), 'Symptomatic');
    expect(tipoMedL10n(en, 'xxx'), 'xxx');
    expect(en.campoNombre, 'Name');
    expect(en.medDosis, 'Dose (optional)');
    expect((await cargar(const Locale('de'))).medTipoTme, 'Basistherapie');
    expect((await cargar(const Locale('fr'))).medTipoTme,
        'Traitement de fond');

    // Tanda «citas».
    expect(en.citasTitulo, 'Medical appointments');
    expect(en.citasProximas, 'Upcoming');
    expect(en.citasPasadas, 'Past');
    expect(en.citasAlCalendario, 'Add to calendar');
    expect(en.citasAvisoTitulo('Neurology'), 'Appointment: Neurology');
    expect((await cargar(const Locale('de'))).citasTitulo, 'Arzttermine');
    expect((await cargar(const Locale('pt'))).citasNueva, 'Nova consulta');

    // Tanda «sueño».
    expect(en.suenoTitulo, 'Sleep');
    expect(en.suenoHasDormido('7 h 30 min'), 'You slept 7 h 30 min');
    expect(en.suenoNNoches(1), '1 night');
    expect(en.suenoNNoches(5), '5 nights');
    expect(en.suenoNDespertares(1), '1 awakening');
    expect(en.suenoNDespertares(3), '3 awakenings');
    expect(calidadSuenoL10n(en, CalidadSueno.bueno), 'Good rest');
    expect(calidadSuenoL10n(en, CalidadSueno.malo), 'Poor rest');
    expect((await cargar(const Locale('de'))).suenoTitulo, 'Schlaf');
    expect((await cargar(const Locale('fr'))).suenoVoyDormir, 'Je vais dormir');

    // Tanda «inyección».
    expect(en.inyTitulo, 'Injection');
    expect(sitioInyeccionL10n(en, 'Muslo izquierdo'), 'Left thigh');
    expect(sitioInyeccionL10n(en, 'Glúteo derecho'), 'Right buttock');
    expect(sitioInyeccionL10n(en, 'Zona libre'), 'Zona libre'); // texto libre
    expect(en.inyRegistrada('Left thigh'), 'Injection logged: Left thigh');
    final ahora = DateTime(2026, 12, 7);
    expect(desdeTextoL10n(en, null, ahora), 'never');
    expect(desdeTextoL10n(en, '2026-12-07', ahora), 'today');
    expect(desdeTextoL10n(en, '2026-12-06', ahora), 'yesterday');
    expect(desdeTextoL10n(en, '2026-12-04', ahora), '3 days ago');
    expect((await cargar(const Locale('de'))).inyTitulo, 'Injektion');

    // Tanda «urgencias».
    expect(en.urgTitulo, 'Emergency card');
    expect(en.urgDiagnostico, 'Diagnosis');
    expect(en.urgTratamiento, 'Current treatment');
    expect(en.urgEmDefault, 'Multiple sclerosis');
    expect(en.campoTelefono, 'Phone');
    expect((await cargar(const Locale('de'))).urgTitulo, 'Notfallkarte');
    expect((await cargar(const Locale('fr'))).urgContacto,
        "Contact d'urgence");

    // Tanda «dolor» (mapa corporal).
    expect(en.dolorTitulo, 'Pain map');
    expect(escalaDolorL10n(en, 0), 'No pain');
    expect(escalaDolorL10n(en, 3), 'Severe');
    expect(zonaDolorL10n(en, 'cabeza'), 'Head');
    expect(zonaDolorL10n(en, 'gemelo_der'), 'Right calf');
    expect(zonaDolorL10n(en, 'zona_rara'), 'zona_rara'); // desconocida
    expect(en.dolorNZonas(1), '1 zone');
    expect(en.dolorNZonas(4), '4 zones');
    expect(en.dolorDiaHoy('Dec 7'), 'Day: Dec 7 (today)');
    expect((await cargar(const Locale('de'))).dolorTitulo, 'Schmerzkarte');

    // Tanda «PDF» (informe y tarjeta de urgencias).
    expect(en.pdfInfEncTitulo, 'Report for neurology');
    expect(en.pdfInfResumen, 'Period summary');
    expect(en.pdfInfDiasCheckin(3, 30), 'Days with check-in: 3 of 30');
    expect(en.pdfInfCaidasEnDias(1), ' on 1 separate day');
    expect(en.pdfInfCaidasEnDias(3), ' on 3 separate days');
    expect(en.pdfInfVbCon('Bladder', 2), 'Bladder: problems on 2 days');
    expect(en.pdfSinDatos, 'no data');
    expect(en.pdfUrgDocTitulo, 'Diario EM — Emergency card');
    expect((await cargar(const Locale('de'))).pdfInfEncTitulo,
        'Bericht für die Neurologie');
  });

  test('el informe PDF se genera en el idioma dado', () async {
    sqfliteFfiInit();
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    const datos = DatosInforme(
      desde: '2026-11-01',
      hasta: '2026-11-30',
      diasPeriodo: 30,
      diasConCheckin: 10,
      mediaAnimo: 1.5,
      mediaFatiga: 2.0,
      sintomas: [],
      brotes: [],
      adherencia: [],
    );
    final es = await construirInformePdf(datos, generado: DateTime(2026, 12, 7));
    final ingles =
        await construirInformePdf(datos, generado: DateTime(2026, 12, 7), l: en);
    expect(String.fromCharCodes(es).startsWith('%PDF'), isTrue);
    expect(String.fromCharCodes(ingles).startsWith('%PDF'), isTrue);
  });

  test('los seis idiomas de la app tienen traducción generada', () {
    final soportados =
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet();
    for (final c in idiomasSoportados) {
      expect(soportados.contains(c), isTrue, reason: 'falta el locale $c');
    }
  });

  group('preferencia de idioma', () {
    test('auto/desconocido → null; código válido → Locale', () {
      expect(localeDesdeAjuste('auto'), isNull);
      expect(localeDesdeAjuste(''), isNull);
      expect(localeDesdeAjuste(null), isNull);
      expect(localeDesdeAjuste('xx'), isNull);
      expect(localeDesdeAjuste('fr'), const Locale('fr'));
      expect(ajusteDesdeLocale(null), 'auto');
      expect(ajusteDesdeLocale(const Locale('de')), 'de');
    });

    test('cambiarIdioma persiste y cargar lo recupera', () async {
      final db = await AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);
      final c = ControladorApariencia();

      await c.cambiarIdioma(db, const Locale('pt'));
      expect(c.value.idioma, const Locale('pt'));

      final c2 = ControladorApariencia();
      await c2.cargar(db);
      expect(c2.value.idioma, const Locale('pt'));

      // Volver a automático borra la preferencia.
      await c.cambiarIdioma(db, null);
      final c3 = ControladorApariencia();
      await c3.cargar(db);
      expect(c3.value.idioma, isNull);

      await db.cerrar();
    });
  });
}
