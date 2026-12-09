import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import 'brote.dart';
import 'caida.dart';
import 'checkin.dart';
import 'cita.dart';
import 'contacto.dart';
import 'dolor_mapa.dart';
import 'entrada_diario.dart';
import 'inyeccion.dart';
import 'correlacion.dart';
import 'informe.dart';
import 'medicamento.dart';
import 'mfis5.dart';
import 'pdds.dart';
import 'pregunta.dart';
import 'sueno.dart';
import 'sintoma_vb.dart';
import 'sintomas_catalogo.dart';
import 'urgencias.dart';

/// Base de datos local de la app. Todo vive en el dispositivo: sin backend,
/// sin cuenta de usuario (ver SPEC §6). El acceso a los datos propios nunca
/// se bloquea. Las migraciones van versionadas y nunca borran datos del
/// usuario.
class AppDb {
  AppDb(this._db);

  final Database _db;

  static const int _version = 17;
  static const String tablaCheckin = 'checkin_diario';
  static const String tablaSintoma = 'sintoma';
  static const String tablaBrote = 'brote';
  static const String tablaMedicamento = 'medicamento';
  static const String tablaToma = 'toma';
  static const String tablaContacto = 'contacto';
  static const String tablaAjuste = 'ajuste';
  static const String tablaCita = 'cita';
  static const String tablaPregunta = 'pregunta';
  static const String tablaDiario = 'diario';
  static const String tablaSueno = 'sueno';
  static const String tablaInyeccion = 'inyeccion';
  static const String tablaMfis = 'mfis';
  static const String tablaSintomaVb = 'sintoma_vb';
  static const String tablaUrgencias = 'urgencias';
  static const String tablaPdds = 'pdds';
  static const String tablaCaida = 'caida';
  static const String tablaDolor = 'dolor';

  /// Abre la base real de la app (ruta por defecto de sqflite en el dispositivo).
  static Future<AppDb> abrir() async {
    final dir = await getDatabasesPath();
    final ruta = p.join(dir, 'diario_em.db');
    final db = await openDatabase(
      ruta,
      version: _version,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
    return AppDb(db);
  }

  /// Abre con una factoría concreta (lo usan las pruebas con ffi en memoria).
  static Future<AppDb> abrirCon(DatabaseFactory factoria, String ruta) async {
    final db = await factoria.openDatabase(
      ruta,
      options: OpenDatabaseOptions(
        version: _version,
        onCreate: _onCreate,
        onUpgrade: _onUpgrade,
      ),
    );
    return AppDb(db);
  }

  /// Todas las tablas de datos del usuario, para la copia de seguridad.
  static const List<String> tablasBackup = [
    tablaCheckin,
    tablaSintoma,
    tablaBrote,
    tablaMedicamento,
    tablaToma,
    tablaContacto,
    tablaAjuste,
    tablaCita,
    tablaPregunta,
    tablaDiario,
    tablaSueno,
    tablaInyeccion,
    tablaMfis,
    tablaSintomaVb,
    tablaUrgencias,
    tablaPdds,
    tablaCaida,
    tablaDolor,
  ];

  /// Exporta todas las tablas como mapa `tabla -> filas` (para la copia).
  Future<Map<String, List<Map<String, Object?>>>> exportarTablas() async {
    final out = <String, List<Map<String, Object?>>>{};
    for (final t in tablasBackup) {
      out[t] = await _db.query(t);
    }
    return out;
  }

  /// Reemplaza todos los datos por los de una copia, en una transacción (todo
  /// o nada). Solo toca las tablas conocidas.
  Future<void> importarTablas(
    Map<String, List<Map<String, Object?>>> datos,
  ) async {
    await _db.transaction((txn) async {
      for (final t in tablasBackup) {
        await txn.delete(t);
        for (final fila in datos[t] ?? const []) {
          await txn.insert(t, fila);
        }
      }
    });
  }

  static Future<void> _onCreate(Database db, int version) async {
    await _crearCheckin(db);
    await _crearSintoma(db);
    await _crearBrote(db);
    await _crearMedicacion(db);
    await _crearContactos(db);
    await _crearAjustes(db);
    await _crearCitas(db);
    await _crearPreguntas(db);
    await _crearDiario(db);
    await _crearSueno(db);
    await _crearInyeccion(db);
    await _crearMfis(db);
    await _crearSintomaVb(db);
    await _crearUrgencias(db);
    await _crearPdds(db);
    await _crearCaida(db);
    await _crearDolor(db);
  }

  static Future<void> _onUpgrade(Database db, int anterior, int nuevo) async {
    if (anterior < 2) {
      await _crearSintoma(db);
    }
    if (anterior < 3) {
      await _crearBrote(db);
    }
    if (anterior < 4) {
      await _crearMedicacion(db);
    }
    if (anterior < 5) {
      await _crearContactos(db);
    }
    if (anterior < 6) {
      await _crearAjustes(db);
    }
    if (anterior < 7) {
      await _crearCitas(db);
    }
    if (anterior < 8) {
      await _crearPreguntas(db);
    }
    if (anterior < 9) {
      await _crearDiario(db);
    }
    if (anterior < 10) {
      await _crearSueno(db);
    }
    if (anterior < 11) {
      await _crearInyeccion(db);
    }
    if (anterior < 12) {
      await _crearMfis(db);
    }
    if (anterior < 13) {
      await _crearSintomaVb(db);
    }
    if (anterior < 14) {
      await _crearUrgencias(db);
    }
    if (anterior < 15) {
      await _crearPdds(db);
    }
    if (anterior < 16) {
      await _crearCaida(db);
    }
    if (anterior < 17) {
      await _crearDolor(db);
    }
  }

  static Future<void> _crearCheckin(Database db) => db.execute('''
      CREATE TABLE $tablaCheckin (
        fecha  TEXT    PRIMARY KEY,
        animo  INTEGER NOT NULL,
        fatiga INTEGER NOT NULL,
        nota   TEXT
      )
    ''');

  static Future<void> _crearSintoma(Database db) => db.execute('''
      CREATE TABLE $tablaSintoma (
        fecha      TEXT    NOT NULL,
        clave      TEXT    NOT NULL,
        intensidad INTEGER NOT NULL,
        PRIMARY KEY (fecha, clave)
      )
    ''');

  static Future<void> _crearBrote(Database db) => db.execute('''
      CREATE TABLE $tablaBrote (
        id            INTEGER PRIMARY KEY AUTOINCREMENT,
        fecha         TEXT    NOT NULL,
        fiebre        INTEGER NOT NULL,
        mayor24h      INTEGER NOT NULL,
        sintoma_nuevo INTEGER NOT NULL,
        nota          TEXT,
        categoria     TEXT    NOT NULL
      )
    ''');

  static Future<void> _crearMedicacion(Database db) async {
    await db.execute('''
      CREATE TABLE $tablaMedicamento (
        id     INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT    NOT NULL,
        tipo   TEXT    NOT NULL,
        dosis  TEXT,
        pauta  TEXT,
        activo INTEGER NOT NULL DEFAULT 1
      )
    ''');
    await db.execute('''
      CREATE TABLE $tablaToma (
        fecha          TEXT    NOT NULL,
        medicamento_id INTEGER NOT NULL,
        PRIMARY KEY (fecha, medicamento_id)
      )
    ''');
  }

  static Future<void> _crearContactos(Database db) => db.execute('''
      CREATE TABLE $tablaContacto (
        id       INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre   TEXT    NOT NULL,
        rol      TEXT,
        telefono TEXT,
        nota     TEXT
      )
    ''');

  static Future<void> _crearAjustes(Database db) => db.execute('''
      CREATE TABLE $tablaAjuste (
        clave TEXT PRIMARY KEY,
        valor TEXT NOT NULL
      )
    ''');

  static Future<void> _crearCitas(Database db) => db.execute('''
      CREATE TABLE $tablaCita (
        id            INTEGER PRIMARY KEY AUTOINCREMENT,
        cuando        TEXT    NOT NULL,
        titulo        TEXT    NOT NULL,
        lugar         TEXT,
        nota          TEXT,
        evento_id     TEXT,
        calendario_id TEXT
      )
    ''');

  static Future<void> _crearPreguntas(Database db) => db.execute('''
      CREATE TABLE $tablaPregunta (
        id          INTEGER PRIMARY KEY AUTOINCREMENT,
        texto       TEXT    NOT NULL,
        creada      TEXT    NOT NULL,
        resuelta    INTEGER NOT NULL DEFAULT 0,
        resuelta_en TEXT
      )
    ''');

  static Future<void> _crearDiario(Database db) => db.execute('''
      CREATE TABLE $tablaDiario (
        fecha TEXT PRIMARY KEY,
        texto TEXT NOT NULL
      )
    ''');

  static Future<void> _crearSueno(Database db) => db.execute('''
      CREATE TABLE $tablaSueno (
        fecha       TEXT PRIMARY KEY,
        acostado    TEXT,
        levantado   TEXT,
        despertares INTEGER NOT NULL DEFAULT 0
      )
    ''');

  static Future<void> _crearInyeccion(Database db) => db.execute('''
      CREATE TABLE $tablaInyeccion (
        id    INTEGER PRIMARY KEY AUTOINCREMENT,
        fecha TEXT NOT NULL,
        sitio TEXT NOT NULL,
        nota  TEXT
      )
    ''');

  static Future<void> _crearMfis(Database db) => db.execute('''
      CREATE TABLE $tablaMfis (
        fecha TEXT PRIMARY KEY,
        p1    INTEGER NOT NULL,
        p2    INTEGER NOT NULL,
        p3    INTEGER NOT NULL,
        p4    INTEGER NOT NULL,
        p5    INTEGER NOT NULL,
        total INTEGER NOT NULL
      )
    ''');

  static Future<void> _crearSintomaVb(Database db) => db.execute('''
      CREATE TABLE $tablaSintomaVb (
        fecha     TEXT    PRIMARY KEY,
        vejiga    INTEGER NOT NULL DEFAULT 0,
        intestino INTEGER NOT NULL DEFAULT 0,
        nota      TEXT
      )
    ''');

  static Future<void> _crearUrgencias(Database db) => db.execute('''
      CREATE TABLE $tablaUrgencias (
        id                INTEGER PRIMARY KEY,
        tipo_em           TEXT,
        alergias          TEXT,
        grupo_sanguineo   TEXT,
        avisos            TEXT,
        contacto_nombre   TEXT,
        contacto_telefono TEXT
      )
    ''');

  static Future<void> _crearPdds(Database db) => db.execute('''
      CREATE TABLE $tablaPdds (
        fecha TEXT    PRIMARY KEY,
        nivel INTEGER NOT NULL,
        nota  TEXT
      )
    ''');

  static Future<void> _crearCaida(Database db) => db.execute('''
      CREATE TABLE $tablaCaida (
        id            INTEGER PRIMARY KEY AUTOINCREMENT,
        fecha         TEXT    NOT NULL,
        lesion        INTEGER NOT NULL DEFAULT 0,
        circunstancia TEXT,
        nota          TEXT
      )
    ''');

  static Future<void> _crearDolor(Database db) => db.execute('''
      CREATE TABLE $tablaDolor (
        fecha      TEXT    NOT NULL,
        zona       TEXT    NOT NULL,
        intensidad INTEGER NOT NULL,
        PRIMARY KEY (fecha, zona)
      )
    ''');

  // --- Check-in diario ---

  /// Guarda el check-in. Un día solo tiene uno: si ya existe, lo reemplaza.
  Future<void> guardarCheckin(Checkin c) async {
    await _db.insert(
      tablaCheckin,
      c.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// El check-in de una fecha (`YYYY-MM-DD`), o null si ese día no se registró.
  Future<Checkin?> checkinDe(String fecha) async {
    final filas = await _db.query(
      tablaCheckin,
      where: 'fecha = ?',
      whereArgs: [fecha],
      limit: 1,
    );
    if (filas.isEmpty) return null;
    return Checkin.fromMap(filas.first);
  }

  /// El check-in de hoy, o null si aún no se ha hecho.
  Future<Checkin?> checkinDeHoy() => checkinDe(Checkin.hoyIso());

  /// Los últimos [n] check-ins, del más reciente al más antiguo.
  Future<List<Checkin>> ultimos(int n) async {
    final filas = await _db.query(
      tablaCheckin,
      orderBy: 'fecha DESC',
      limit: n,
    );
    return filas.map(Checkin.fromMap).toList();
  }

  // --- Síntomas del día ---

  /// Guarda las intensidades de síntomas de un día. Las de intensidad 0
  /// (ausente) se borran, para no guardar ruido.
  Future<void> guardarSintomas(String fecha, Map<String, int> intensidades) async {
    await _db.transaction((txn) async {
      for (final e in intensidades.entries) {
        if (e.value > 0) {
          await txn.insert(
            tablaSintoma,
            {'fecha': fecha, 'clave': e.key, 'intensidad': e.value},
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        } else {
          await txn.delete(
            tablaSintoma,
            where: 'fecha = ? AND clave = ?',
            whereArgs: [fecha, e.key],
          );
        }
      }
    });
  }

  /// Mapa clave→intensidad de los síntomas registrados ese día (solo > 0).
  Future<Map<String, int>> sintomasDe(String fecha) async {
    final filas = await _db.query(
      tablaSintoma,
      where: 'fecha = ?',
      whereArgs: [fecha],
    );
    return {
      for (final f in filas) f['clave'] as String: f['intensidad'] as int,
    };
  }

  /// Cuántos síntomas tiene registrado cada día (fecha→nº). Útil para el
  /// historial sin traer todas las filas.
  Future<Map<String, int>> conteoSintomasPorDia() async {
    final filas = await _db.rawQuery(
      'SELECT fecha, COUNT(*) AS n FROM $tablaSintoma GROUP BY fecha',
    );
    return {
      for (final f in filas) f['fecha'] as String: f['n'] as int,
    };
  }

  // --- Brotes ---

  /// Guarda un brote y devuelve su id.
  Future<int> guardarBrote(Brote b) {
    return _db.insert(tablaBrote, b.toMap());
  }

  /// Los últimos [n] brotes registrados, del más reciente al más antiguo.
  Future<List<Brote>> brotesRecientes(int n) async {
    final filas = await _db.query(
      tablaBrote,
      orderBy: 'fecha DESC, id DESC',
      limit: n,
    );
    return filas.map(Brote.fromMap).toList();
  }

  // --- Medicación y adherencia ---

  /// Crea (si no tiene id) o actualiza un medicamento. Devuelve su id.
  Future<int> guardarMedicamento(Medicamento m) async {
    if (m.id == null) {
      return _db.insert(tablaMedicamento, m.toMap());
    }
    await _db.update(
      tablaMedicamento,
      m.toMap(),
      where: 'id = ?',
      whereArgs: [m.id],
    );
    return m.id!;
  }

  /// Los medicamentos activos, por nombre.
  Future<List<Medicamento>> medicamentosActivos() async {
    final filas = await _db.query(
      tablaMedicamento,
      where: 'activo = 1',
      orderBy: 'nombre COLLATE NOCASE',
    );
    return filas.map(Medicamento.fromMap).toList();
  }

  /// Oculta un medicamento sin borrar su historial de adherencia.
  Future<void> desactivarMedicamento(int id) => _db.update(
        tablaMedicamento,
        {'activo': 0},
        where: 'id = ?',
        whereArgs: [id],
      );

  /// Marca (o desmarca) la toma de un medicamento en un día.
  Future<void> marcarToma(String fecha, int medicamentoId, bool tomada) async {
    if (tomada) {
      await _db.insert(
        tablaToma,
        {'fecha': fecha, 'medicamento_id': medicamentoId},
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } else {
      await _db.delete(
        tablaToma,
        where: 'fecha = ? AND medicamento_id = ?',
        whereArgs: [fecha, medicamentoId],
      );
    }
  }

  /// Ids de los medicamentos marcados como tomados ese día.
  Future<Set<int>> tomasDe(String fecha) async {
    final filas = await _db.query(
      tablaToma,
      columns: ['medicamento_id'],
      where: 'fecha = ?',
      whereArgs: [fecha],
    );
    return filas.map((f) => f['medicamento_id'] as int).toSet();
  }

  // --- Informe por periodo ---

  /// Check-ins de un rango (fechas ISO, ambos inclusive), de más antiguo a
  /// más reciente.
  Future<List<Checkin>> checkinsEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaCheckin,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
      orderBy: 'fecha',
    );
    return filas.map(Checkin.fromMap).toList();
  }

  /// Brotes de un rango, del más reciente al más antiguo.
  Future<List<Brote>> brotesEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaBrote,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
      orderBy: 'fecha DESC, id DESC',
    );
    return filas.map(Brote.fromMap).toList();
  }

  /// Resumen de síntomas del rango: cada clave con sus días e intensidad
  /// media, de más frecuente a menos.
  Future<List<ResumenSintoma>> resumenSintomasEntre(
      String desde, String hasta) async {
    final filas = await _db.rawQuery(
      'SELECT clave, COUNT(*) AS dias, AVG(intensidad) AS media '
      'FROM $tablaSintoma WHERE fecha BETWEEN ? AND ? '
      'GROUP BY clave ORDER BY dias DESC, clave',
      [desde, hasta],
    );
    return [
      for (final f in filas)
        ResumenSintoma(
          clave: f['clave'] as String,
          etiqueta: etiquetaSintoma(f['clave'] as String),
          dias: f['dias'] as int,
          mediaIntensidad: (f['media'] as num).toDouble(),
        ),
    ];
  }

  /// Días con toma registrada por medicamento en el rango (id→nº de días).
  Future<Map<int, int>> diasTomadoEntre(String desde, String hasta) async {
    final filas = await _db.rawQuery(
      'SELECT medicamento_id, COUNT(*) AS n FROM $tablaToma '
      'WHERE fecha BETWEEN ? AND ? GROUP BY medicamento_id',
      [desde, hasta],
    );
    return {
      for (final f in filas) f['medicamento_id'] as int: f['n'] as int,
    };
  }

  /// Registros de sueño de un rango (por fecha de la noche), de más antiguo a
  /// más reciente.
  Future<List<Sueno>> suenosEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaSueno,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
      orderBy: 'fecha',
    );
    return filas.map(Sueno.fromMap).toList();
  }

  /// Arma los datos del informe para el periodo [desde]..[hasta] (inclusive).
  Future<DatosInforme> datosInforme(DateTime desde, DateTime hasta) async {
    final di = Checkin.hoyIso(desde);
    final hi = Checkin.hoyIso(hasta);
    final checkins = await checkinsEntre(di, hi);
    final sintomas = await resumenSintomasEntre(di, hi);
    final brotes = await brotesEntre(di, hi);
    final medicamentos = await medicamentosActivos();
    final diasTomado = await diasTomadoEntre(di, hi);
    final suenosP = await suenosEntre(di, hi);
    final mfisP = await mfisEntre(di, hi);
    final vbP = await sintomasVbEntre(di, hi);
    final pddsP = await pddsEntre(di, hi);
    final caidasP = await caidasEntre(di, hi);
    final dolorP = await dolorEntre(di, hi);
    return DatosInforme.construir(
      desde: di,
      hasta: hi,
      diasPeriodo: diasInclusive(di, hi),
      checkins: checkins,
      sintomas: sintomas,
      brotes: brotes,
      medicamentos: medicamentos,
      diasTomadoPorMed: diasTomado,
      suenos: suenosP,
      mfis: mfisP,
      vb: vbP,
      pdds: pddsP,
      caidas: caidasP,
      dolor: dolorP,
    );
  }

  // --- Motor de correlación ---

  /// Síntomas por día en un rango: fecha → {clave: intensidad}.
  Future<Map<String, Map<String, int>>> sintomasPorDiaEntre(
      String desde, String hasta) async {
    final filas = await _db.query(
      tablaSintoma,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
    );
    final mapa = <String, Map<String, int>>{};
    for (final f in filas) {
      final fecha = f['fecha'] as String;
      (mapa[fecha] ??= {})[f['clave'] as String] = f['intensidad'] as int;
    }
    return mapa;
  }

  /// La fecha del primer check-in (ISO), o null si no hay ninguno. La usa el
  /// rango «Todo» del Historial y del Informe.
  Future<String?> primeraFechaCheckin() async {
    final filas = await _db.rawQuery('SELECT MIN(fecha) AS m FROM $tablaCheckin');
    return filas.first['m'] as String?;
  }

  /// Analiza los patrones de los últimos [dias] días (ventana por defecto 1
  /// año: cuantos más datos, más fiable la correlación).
  Future<ResultadoPatrones> patronesRecientes({int dias = 365}) async {
    final hasta = DateTime.now();
    final desde = hasta.subtract(Duration(days: dias - 1));
    final di = Checkin.hoyIso(desde);
    final hi = Checkin.hoyIso(hasta);
    final checkins = await checkinsEntre(di, hi);
    final sintomas = await sintomasPorDiaEntre(di, hi);
    final datos = [
      for (final c in checkins)
        DiaDato(
          fecha: c.fecha,
          animo: c.animo,
          fatiga: c.fatiga,
          sintomas: sintomas[c.fecha] ?? const {},
        ),
    ];
    return analizarPatrones(datos);
  }

  // --- Equipo de atención ---

  /// Crea (si no tiene id) o actualiza un contacto. Devuelve su id.
  Future<int> guardarContacto(Contacto c) async {
    if (c.id == null) {
      return _db.insert(tablaContacto, c.toMap());
    }
    await _db.update(
      tablaContacto,
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
    return c.id!;
  }

  /// Los contactos del equipo, por nombre.
  Future<List<Contacto>> contactos() async {
    final filas = await _db.query(
      tablaContacto,
      orderBy: 'nombre COLLATE NOCASE',
    );
    return filas.map(Contacto.fromMap).toList();
  }

  /// Borra un contacto.
  Future<void> eliminarContacto(int id) =>
      _db.delete(tablaContacto, where: 'id = ?', whereArgs: [id]);

  // --- Citas médicas ---

  /// Crea (si no tiene id) o actualiza una cita. Devuelve su id.
  Future<int> guardarCita(Cita c) async {
    if (c.id == null) {
      return _db.insert(tablaCita, c.toMap());
    }
    await _db.update(
      tablaCita,
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
    return c.id!;
  }

  /// Todas las citas, de la más próxima a la más lejana por fecha y hora.
  Future<List<Cita>> citas() async {
    final filas = await _db.query(tablaCita, orderBy: 'cuando');
    return filas.map(Cita.fromMap).toList();
  }

  /// Una cita por su id, o null.
  Future<Cita?> citaPorId(int id) async {
    final filas = await _db.query(
      tablaCita,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (filas.isEmpty) return null;
    return Cita.fromMap(filas.first);
  }

  /// Borra una cita.
  Future<void> eliminarCita(int id) =>
      _db.delete(tablaCita, where: 'id = ?', whereArgs: [id]);

  // --- Preguntas para la consulta ---

  /// Crea (si no tiene id) o actualiza una pregunta. Devuelve su id.
  Future<int> guardarPregunta(Pregunta p) async {
    if (p.id == null) {
      return _db.insert(tablaPregunta, p.toMap());
    }
    await _db.update(
      tablaPregunta,
      p.toMap(),
      where: 'id = ?',
      whereArgs: [p.id],
    );
    return p.id!;
  }

  /// Todas las preguntas: primero las pendientes, y dentro de cada grupo las
  /// más recientes arriba.
  Future<List<Pregunta>> preguntas() async {
    final filas = await _db.query(
      tablaPregunta,
      orderBy: 'resuelta ASC, creada DESC, id DESC',
    );
    return filas.map(Pregunta.fromMap).toList();
  }

  /// Las preguntas pendientes (sin resolver), de más reciente a más antigua.
  Future<List<Pregunta>> preguntasPendientes() async {
    final filas = await _db.query(
      tablaPregunta,
      where: 'resuelta = 0',
      orderBy: 'creada DESC, id DESC',
    );
    return filas.map(Pregunta.fromMap).toList();
  }

  /// Marca una pregunta como resuelta o pendiente, guardando la fecha.
  Future<void> marcarPreguntaResuelta(int id, bool resuelta,
      {String? fecha}) async {
    await _db.update(
      tablaPregunta,
      {
        'resuelta': resuelta ? 1 : 0,
        'resuelta_en': resuelta ? (fecha ?? _hoyIso()) : null,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Borra una pregunta.
  Future<void> eliminarPregunta(int id) =>
      _db.delete(tablaPregunta, where: 'id = ?', whereArgs: [id]);

  // --- Diario libre ---

  /// Guarda (o reemplaza) la entrada del diario de un día. Si el texto queda
  /// vacío, borra la entrada (no guardamos notas en blanco).
  Future<void> guardarEntradaDiario(String fecha, String texto) async {
    final limpio = texto.trim();
    if (limpio.isEmpty) {
      await _db.delete(tablaDiario, where: 'fecha = ?', whereArgs: [fecha]);
      return;
    }
    await _db.insert(
      tablaDiario,
      {'fecha': fecha, 'texto': limpio},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// La entrada de un día, o null si ese día no tiene.
  Future<EntradaDiario?> entradaDiarioDe(String fecha) async {
    final filas = await _db.query(
      tablaDiario,
      where: 'fecha = ?',
      whereArgs: [fecha],
      limit: 1,
    );
    if (filas.isEmpty) return null;
    return EntradaDiario.fromMap(filas.first);
  }

  /// Todas las entradas del diario, de la más reciente a la más antigua.
  Future<List<EntradaDiario>> entradasDiario() async {
    final filas = await _db.query(tablaDiario, orderBy: 'fecha DESC');
    return filas.map(EntradaDiario.fromMap).toList();
  }

  /// Borra la entrada del diario de un día.
  Future<void> eliminarEntradaDiario(String fecha) =>
      _db.delete(tablaDiario, where: 'fecha = ?', whereArgs: [fecha]);

  // --- Sueño ---

  /// Crea o reemplaza el registro de sueño de una noche.
  Future<void> guardarSueno(Sueno s) async {
    await _db.insert(
      tablaSueno,
      s.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// El registro de sueño de una noche, o null.
  Future<Sueno?> suenoDe(String fecha) async {
    final filas = await _db.query(
      tablaSueno,
      where: 'fecha = ?',
      whereArgs: [fecha],
      limit: 1,
    );
    if (filas.isEmpty) return null;
    return Sueno.fromMap(filas.first);
  }

  /// Todas las noches, de la más reciente a la más antigua.
  Future<List<Sueno>> suenos() async {
    final filas = await _db.query(tablaSueno, orderBy: 'fecha DESC');
    return filas.map(Sueno.fromMap).toList();
  }

  /// Botón «Me voy a dormir»: fija la hora de acostarse de una noche sin tocar
  /// el resto. Devuelve el registro resultante.
  Future<Sueno> fijarAcostado(String fecha, DateTime cuando) async {
    final actual = await suenoDe(fecha) ?? Sueno(fecha: fecha);
    final nuevo = actual.copiarCon(acostado: Sueno.isoDateTime(cuando));
    await guardarSueno(nuevo);
    return nuevo;
  }

  /// Botón «Me levanto»: fija la hora de levantarse de una noche sin tocar el
  /// resto. Devuelve el registro resultante.
  Future<Sueno> fijarLevantado(String fecha, DateTime cuando) async {
    final actual = await suenoDe(fecha) ?? Sueno(fecha: fecha);
    final nuevo = actual.copiarCon(levantado: Sueno.isoDateTime(cuando));
    await guardarSueno(nuevo);
    return nuevo;
  }

  /// Suma [delta] a los despertares de una noche (nunca por debajo de 0).
  Future<Sueno> ajustarDespertares(String fecha, int delta) async {
    final actual = await suenoDe(fecha) ?? Sueno(fecha: fecha);
    final n = (actual.despertares + delta).clamp(0, 99);
    final nuevo = actual.copiarCon(despertares: n);
    await guardarSueno(nuevo);
    return nuevo;
  }

  /// Borra el registro de sueño de una noche.
  Future<void> eliminarSueno(String fecha) =>
      _db.delete(tablaSueno, where: 'fecha = ?', whereArgs: [fecha]);

  // --- Inyecciones (rotación de sitio) ---

  /// Crea (si no tiene id) o actualiza una inyección. Devuelve su id.
  Future<int> guardarInyeccion(Inyeccion i) async {
    if (i.id == null) {
      return _db.insert(tablaInyeccion, i.toMap());
    }
    await _db.update(
      tablaInyeccion,
      i.toMap(),
      where: 'id = ?',
      whereArgs: [i.id],
    );
    return i.id!;
  }

  /// Todas las inyecciones, de la más reciente a la más antigua.
  Future<List<Inyeccion>> inyecciones() async {
    final filas = await _db.query(
      tablaInyeccion,
      orderBy: 'fecha DESC, id DESC',
    );
    return filas.map(Inyeccion.fromMap).toList();
  }

  /// Borra una inyección.
  Future<void> eliminarInyeccion(int id) =>
      _db.delete(tablaInyeccion, where: 'id = ?', whereArgs: [id]);

  // --- Fatiga (MFIS-5) ---

  /// Crea o reemplaza el cuestionario MFIS-5 de un día.
  Future<void> guardarMfis(Mfis5 m) async {
    await _db.insert(
      tablaMfis,
      m.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// El MFIS-5 de un día, o null.
  Future<Mfis5?> mfisDe(String fecha) async {
    final filas = await _db.query(
      tablaMfis,
      where: 'fecha = ?',
      whereArgs: [fecha],
      limit: 1,
    );
    if (filas.isEmpty) return null;
    return Mfis5.fromMap(filas.first);
  }

  /// Todos los cuestionarios MFIS-5, del más reciente al más antiguo.
  Future<List<Mfis5>> listaMfis() async {
    final filas = await _db.query(tablaMfis, orderBy: 'fecha DESC');
    return filas.map(Mfis5.fromMap).toList();
  }

  /// Cuestionarios MFIS-5 de un rango (ISO, inclusive), de antiguo a reciente.
  Future<List<Mfis5>> mfisEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaMfis,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
      orderBy: 'fecha',
    );
    return filas.map(Mfis5.fromMap).toList();
  }

  /// Borra el MFIS-5 de un día.
  Future<void> eliminarMfis(String fecha) =>
      _db.delete(tablaMfis, where: 'fecha = ?', whereArgs: [fecha]);

  // --- Discapacidad (PDDS) ---

  /// Crea o reemplaza el registro PDDS de un día.
  Future<void> guardarPdds(Pdds p) async {
    await _db.insert(
      tablaPdds,
      p.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// El PDDS de un día, o null.
  Future<Pdds?> pddsDe(String fecha) async {
    final filas = await _db.query(
      tablaPdds,
      where: 'fecha = ?',
      whereArgs: [fecha],
      limit: 1,
    );
    if (filas.isEmpty) return null;
    return Pdds.fromMap(filas.first);
  }

  /// Todos los registros PDDS, del más reciente al más antiguo.
  Future<List<Pdds>> listaPdds() async {
    final filas = await _db.query(tablaPdds, orderBy: 'fecha DESC');
    return filas.map(Pdds.fromMap).toList();
  }

  /// Registros PDDS de un rango (ISO, inclusive), de antiguo a reciente.
  Future<List<Pdds>> pddsEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaPdds,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
      orderBy: 'fecha',
    );
    return filas.map(Pdds.fromMap).toList();
  }

  /// Borra el PDDS de un día.
  Future<void> eliminarPdds(String fecha) =>
      _db.delete(tablaPdds, where: 'fecha = ?', whereArgs: [fecha]);

  // --- Caídas ---

  /// Crea (si no tiene id) o actualiza una caída. Devuelve su id.
  Future<int> guardarCaida(Caida c) async {
    if (c.id == null) {
      return _db.insert(tablaCaida, c.toMap());
    }
    await _db.update(
      tablaCaida,
      c.toMap(),
      where: 'id = ?',
      whereArgs: [c.id],
    );
    return c.id!;
  }

  /// Todas las caídas, de la más reciente a la más antigua.
  Future<List<Caida>> caidas() async {
    final filas = await _db.query(
      tablaCaida,
      orderBy: 'fecha DESC, id DESC',
    );
    return filas.map(Caida.fromMap).toList();
  }

  /// Caídas de un rango (ISO, inclusive), de la más reciente a la más antigua.
  Future<List<Caida>> caidasEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaCaida,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
      orderBy: 'fecha DESC, id DESC',
    );
    return filas.map(Caida.fromMap).toList();
  }

  /// Borra una caída.
  Future<void> eliminarCaida(int id) =>
      _db.delete(tablaCaida, where: 'id = ?', whereArgs: [id]);

  // --- Mapa corporal del dolor ---

  /// Guarda las intensidades de dolor por zona de un día. Las de intensidad 0
  /// (sin dolor) se borran, para no guardar ruido.
  Future<void> guardarDolor(String fecha, Map<String, int> intensidades) async {
    await _db.transaction((txn) async {
      for (final e in intensidades.entries) {
        if (e.value > 0) {
          await txn.insert(
            tablaDolor,
            {'fecha': fecha, 'zona': e.key, 'intensidad': e.value},
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        } else {
          await txn.delete(
            tablaDolor,
            where: 'fecha = ? AND zona = ?',
            whereArgs: [fecha, e.key],
          );
        }
      }
    });
  }

  /// Mapa zona→intensidad del dolor registrado ese día (solo > 0).
  Future<Map<String, int>> dolorDe(String fecha) async {
    final filas = await _db.query(
      tablaDolor,
      where: 'fecha = ?',
      whereArgs: [fecha],
    );
    return {
      for (final f in filas) f['zona'] as String: f['intensidad'] as int,
    };
  }

  /// Cuántas zonas con dolor tiene cada día (fecha→nº). Para el historial.
  Future<Map<String, int>> conteoDolorPorDia() async {
    final filas = await _db.rawQuery(
      'SELECT fecha, COUNT(*) AS n FROM $tablaDolor GROUP BY fecha '
      'ORDER BY fecha DESC',
    );
    return {
      for (final f in filas) f['fecha'] as String: f['n'] as int,
    };
  }

  /// Filas de dolor de un rango (ISO, inclusive), para el informe.
  Future<List<RegistroDolor>> dolorEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaDolor,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
    );
    return filas.map(RegistroDolor.fromMap).toList();
  }

  // --- Síntomas de vejiga e intestino ---

  /// Crea o reemplaza el registro de vejiga/intestino de un día. Si queda
  /// vacío (sin molestias ni nota), borra la entrada para no guardar ruido.
  Future<void> guardarSintomaVb(SintomaVb s) async {
    if (s.vacio) {
      await eliminarSintomaVb(s.fecha);
      return;
    }
    await _db.insert(
      tablaSintomaVb,
      s.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// El registro de vejiga/intestino de un día, o null.
  Future<SintomaVb?> sintomaVbDe(String fecha) async {
    final filas = await _db.query(
      tablaSintomaVb,
      where: 'fecha = ?',
      whereArgs: [fecha],
      limit: 1,
    );
    if (filas.isEmpty) return null;
    return SintomaVb.fromMap(filas.first);
  }

  /// Todos los registros, del más reciente al más antiguo.
  Future<List<SintomaVb>> sintomasVb() async {
    final filas = await _db.query(tablaSintomaVb, orderBy: 'fecha DESC');
    return filas.map(SintomaVb.fromMap).toList();
  }

  /// Registros de un rango (ISO, inclusive), de antiguo a reciente.
  Future<List<SintomaVb>> sintomasVbEntre(String desde, String hasta) async {
    final filas = await _db.query(
      tablaSintomaVb,
      where: 'fecha BETWEEN ? AND ?',
      whereArgs: [desde, hasta],
      orderBy: 'fecha',
    );
    return filas.map(SintomaVb.fromMap).toList();
  }

  /// Borra el registro de vejiga/intestino de un día.
  Future<void> eliminarSintomaVb(String fecha) =>
      _db.delete(tablaSintomaVb, where: 'fecha = ?', whereArgs: [fecha]);

  // --- Tarjeta de urgencias ---

  /// Guarda (reemplaza) los datos de urgencias. Único registro. Si quedan
  /// vacíos, borra la fila para no dejar ruido.
  Future<void> guardarUrgencias(DatosUrgencias datos) async {
    final limpio = datos.normalizado();
    if (limpio.vacio) {
      await _db.delete(tablaUrgencias);
      return;
    }
    await _db.insert(
      tablaUrgencias,
      limpio.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Los datos de urgencias guardados, o un registro vacío si no hay.
  Future<DatosUrgencias> leerUrgencias() async {
    final filas = await _db.query(tablaUrgencias, limit: 1);
    if (filas.isEmpty) return const DatosUrgencias();
    return DatosUrgencias.fromMap(filas.first);
  }

  static String _hoyIso() {
    final d = DateTime.now();
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${dos(d.month)}-${dos(d.day)}';
  }

  // --- Ajustes ---

  /// Borra TODOS los datos del usuario (SPEC §6/§8: el acceso a los datos
  /// propios es suyo, incluido borrarlos). No se puede deshacer. No toca los
  /// ajustes (hora del recordatorio, etc.): son preferencias, no datos de EM.
  Future<void> borrarTodo() async {
    await _db.transaction((txn) async {
      for (final tabla in const [
        tablaCheckin,
        tablaSintoma,
        tablaBrote,
        tablaMedicamento,
        tablaToma,
        tablaContacto,
        tablaCita,
        tablaPregunta,
        tablaDiario,
        tablaSueno,
        tablaInyeccion,
        tablaMfis,
        tablaSintomaVb,
        tablaUrgencias,
        tablaPdds,
        tablaCaida,
        tablaDolor,
      ]) {
        await txn.delete(tabla);
      }
    });
  }

  // --- Ajustes clave-valor ---

  /// El valor de un ajuste, o null si no está.
  Future<String?> leerAjuste(String clave) async {
    final filas = await _db.query(
      tablaAjuste,
      columns: ['valor'],
      where: 'clave = ?',
      whereArgs: [clave],
      limit: 1,
    );
    return filas.isEmpty ? null : filas.first['valor'] as String;
  }

  /// Guarda (o reemplaza) un ajuste.
  Future<void> guardarAjuste(String clave, String valor) async {
    await _db.insert(
      tablaAjuste,
      {'clave': clave, 'valor': valor},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> cerrar() => _db.close();
}
