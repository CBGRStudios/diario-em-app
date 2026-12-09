# Diario EM

Diario de autoseguimiento para personas con **esclerosis múltiple (EM)**.
Registra síntomas, brotes, estado de ánimo, fatiga, sueño, medicación, mapa del
dolor, caídas, citas y más, y genera un informe en PDF para tu neurólogo.

## Privacidad

**Todos los datos se guardan únicamente en tu dispositivo** (SQLite local).

- Sin cuenta de usuario, sin servidor, sin backend.
- **No tiene permiso de INTERNET** en la versión de publicación: la app no envía
  datos a ningún sitio.
- Sin analítica, sin publicidad y sin SDKs de terceros que recojan datos.

Lo que salga de la app (compartir el informe PDF, la copia de seguridad, abrir un
enlace o el calendario) lo decides tú con las apps del sistema.

## Funciones

- Check-in diario: ánimo, fatiga, sueño y medicación.
- Seguimiento de brotes, escalas, mapa del dolor y caídas.
- Tarjeta de urgencias, contactos del equipo médico y citas.
- Recordatorio diario mediante notificación local.
- Informe en PDF y copia de seguridad local (exportar/importar).

## Compilar

Requiere [Flutter](https://docs.flutter.dev/). Android 7.0 (API 24) o superior.

```sh
flutter pub get
flutter build apk --release
```

## Autor y licencia

Autor: **Borja Ahijado Ventura** (CBGR Studios).

Este programa es software libre: puedes redistribuirlo y/o modificarlo bajo los
términos de la **GNU General Public License v3.0 o posterior (GPL-3.0-or-later)**,
publicada por la Free Software Foundation. Se distribuye con la esperanza de que
sea útil, pero SIN NINGUNA GARANTÍA. Consulta el fichero [LICENSE](LICENSE).
