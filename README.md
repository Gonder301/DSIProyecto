# DSIProyecto
Proyecto del curso Diseño de Sistemas de Información

## Configuración del Entorno

Para ejecutar este proyecto, es necesario configurar ciertos archivos con credenciales privadas que no se incluyen en el repositorio por seguridad.

### 1. Archivo de Configuración General (`config.properties`)

1. Navega a la carpeta `src/main/resources/`.
2. Copia el archivo `config.properties.template` y renómbralo a `config.properties`.
3. Abre `config.properties` y completa los campos con tu información:

   ```properties
   # Base de Datos
   db.host=TU_HOST_DE_BD
   db.port=3306
   db.name=nombre_de_tu_bd
   db.user=tu_usuario
   db.password=tu_contraseña

   # Gmail Service (para envío de correos)
   gmail.username=tu_correo@gmail.com
   gmail.password=tu_contraseña_de_aplicacion
   ```

   **Nota para Gmail:** No uses tu contraseña habitual. Debes generar una "Contraseña de aplicación" desde tu cuenta de Google (Seguridad -> Verificación en 2 pasos -> Contraseñas de aplicaciones).

### 2. Google Drive API (`client_secret.json`)

El sistema utiliza la API de Google Drive para subir archivos.

1. Ve a la [Consola de Google Cloud](https://console.cloud.google.com/).
2. Crea un nuevo proyecto.
3. Habilita la **Google Drive API**.
4. Ve a **Credenciales** y crea una credencial de tipo **ID de cliente de OAuth 2.0** (Aplicación de escritorio).
5. Descarga el archivo JSON de las credenciales.
6. Renombra el archivo descargado a `client_secret.json`.
7. Colócalo en la carpeta `src/main/resources/`.

   *Puedes usar `src/main/resources/client_secret.json.template` como referencia del formato, pero es mejor usar el archivo descargado directamente.*

### 3. Ejecución Inicial

Al ejecutar la aplicación por primera vez y realizar una acción que requiera Drive (como subir un archivo), se abrirá una ventana del navegador solicitando permisos.
- Inicia sesión con la cuenta de Google que deseas usar.
- Acepta los permisos.
- Esto generará automáticamente una carpeta `tokens/` en la raíz del proyecto. No borres esta carpeta a menos que desees re-autenticarte.
