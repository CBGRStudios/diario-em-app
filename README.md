# Diario EM — app de registro y control de la esclerosis múltiple

**App Android gratuita para registrar brotes, síntomas y medicación de la esclerosis
múltiple (EM) y generar un informe PDF para el neurólogo.** Funciona **sin cuenta y sin
conexión**: todos los datos se guardan solo en tu móvil. Software libre (GPL-3.0),
disponible en **6 idiomas** (español, inglés, francés, alemán, italiano y portugués).

> _Free, open-source Android app to track multiple sclerosis (MS): log relapses,
> symptoms, fatigue, sleep and medication, and export a PDF report for your
> neurologist. No account, no internet, 100% on-device._

## Descargar

- 🌐 **Web oficial:** <https://diario-em.cbgrstudios.com>
- 📥 **APK (última versión):** <https://github.com/CBGRStudios/diario-em/releases/latest>
- 🔄 **Actualizaciones automáticas:** con [Obtainium](https://github.com/ImranR98/Obtainium), añadiendo la dirección del repositorio de versiones `https://github.com/CBGRStudios/diario-em`

## Guías

Contenido sobre cómo llevar el seguimiento de la EM (también en
[inglés](https://diario-em.cbgrstudios.com/en/) y los demás idiomas):

- [Cómo registrar un brote](https://diario-em.cbgrstudios.com/registro-brotes-esclerosis-multiple/)
- [Llevar el control de la EM](https://diario-em.cbgrstudios.com/control-esclerosis-multiple-app/)
- [Qué llevar a la consulta del neurólogo](https://diario-em.cbgrstudios.com/informe-neurologo-esclerosis-multiple/)
- [Escalas PDDS y MFIS-5](https://diario-em.cbgrstudios.com/escalas-pdds-mfis5/)

## Privacidad

**Todos los datos se guardan únicamente en tu dispositivo** (SQLite local).

- Sin cuenta de usuario, sin servidor, sin backend.
- **No tiene permiso de INTERNET** en la versión de publicación: la app no envía
  datos a ningún sitio.
- Sin analítica, sin publicidad y sin SDKs de terceros que recojan datos.
- Sin ningún laboratorio ni empresa farmacéutica detrás.

Lo que salga de la app (compartir el informe PDF, la copia de seguridad, abrir un
enlace o el calendario) lo decides tú con las apps del sistema.

## Funciones

- Check-in diario: ánimo, fatiga, sueño y medicación.
- Registro de brotes con triaje orientativo (ayuda a distinguir un pseudobrote por calor).
- Escalas **PDDS** y **MFIS-5**, mapa del dolor y registro de caídas.
- Tarjeta de urgencias, contactos del equipo médico y citas.
- Recordatorio diario mediante notificación local.
- Informe en PDF y copia de seguridad local (exportar/importar).

## Idiomas

Español · English · Français · Deutsch · Italiano · Português

## Compilar

Requiere [Flutter](https://docs.flutter.dev/). Android 7.0 (API 24) o superior.

```sh
flutter pub get
flutter build apk --release
```

## Aviso

Diario EM es una herramienta de autoseguimiento. **No es un dispositivo médico, no
ofrece diagnósticos y no sustituye la valoración de tu equipo de esclerosis múltiple.**

## Autor y licencia

Autor: **CBGR Studios** · <https://cbgrstudios.com>

Este programa es software libre: puedes redistribuirlo y/o modificarlo bajo los
términos de la **GNU General Public License v3.0 o posterior (GPL-3.0-or-later)**,
publicada por la Free Software Foundation. Se distribuye con la esperanza de que
sea útil, pero SIN NINGUNA GARANTÍA. Consulta el fichero [LICENSE](LICENSE).
