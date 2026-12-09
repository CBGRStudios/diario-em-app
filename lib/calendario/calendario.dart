import 'package:add_2_calendar/add_2_calendar.dart' as a2c;

import '../data/cita.dart';

/// Añade una cita al calendario de Android abriendo la pantalla nativa de
/// «nuevo evento» ya rellena (título, fecha, hora, lugar y nota). No pide
/// permisos ni accede a la agenda: solo le pasa el evento al sistema y la
/// persona confirma con un toque. Se le da una duración fija de 1 hora.
///
/// Nota: device_calendar (sincronización silenciosa, con editar/borrar desde la
/// app) no es viable aquí: su versión moderna exige `timezone 0.9` y la app usa
/// `timezone 0.11` (lo arrastran las notificaciones), y la antigua no compila
/// con el Gradle actual. Esta vía por intent es la que sí construye.
Future<bool> anadirCitaAlCalendario(Cita cita) {
  final inicio = cita.fechaHora;
  return a2c.Add2Calendar.addEvent2Cal(
    a2c.Event(
      title: cita.titulo,
      description: cita.nota,
      location: cita.lugar,
      startDate: inicio,
      endDate: inicio.add(const Duration(hours: 1)),
    ),
  );
}
