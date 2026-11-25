# Ferrefix Backend

Backend de Ferrefix, pensado para gestionar tanto la venta de productos de ferretería como el arriendo de maquinaria y resolver grandes necesidades de los usuarios del mundo ferretero. Está construido con Java 21 y Spring Boot 4.1.2 bajo una arquitectura de microservicios, donde cada módulo (usuarios, catálogo, pedidos y arriendos) corre aislado con su propia base de datos MySQL (Database per Service).

![Java](https://img.shields.io/badge/Java-21-ED8B00?style=flat-square&logo=openjdk&logoColor=white) ![Spring Boot](https://img.shields.io/badge/Spring_Boot-4.1.2-6DB33F?style=flat-square&logo=springboot&logoColor=white) ![MySQL](https://img.shields.io/badge/MySQL-8.4-4479A1?style=flat-square&logo=mysql&logoColor=white) ![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white) ![Liquibase](https://img.shields.io/badge/Liquibase-2962FF?style=flat-square&logo=liquibase&logoColor=white) ![JWT](https://img.shields.io/badge/JWT-black?style=flat-square&logo=jsonwebtokens&logoColor=white)

---

## Arquitectura

Ferrefix se compone de un **API Gateway** que expone un único punto de entrada y enruta hacia cuatro microservicios de negocio, cada uno con su propia base de datos MySQL aislada.

```mermaid
flowchart LR
    C[Cliente / Frontend] -->|HTTP :8080| GW[API Gateway]
    GW -->|:8081| AUTH[ms-auth]
    GW -->|:8082| CAT[ms-catalogo]
    GW -->|:8083| ORD[ms-ordenes]
    GW -->|:8084| ARR[ms-arriendos]

    AUTH --- DBA[(ferrefix_auth)]
    CAT  --- DBC[(ferrefix_catalogo)]
    ORD  --- DBO[(ferrefix_ordenes)]
    ARR  --- DBR[(ferrefix_arriendos)]
```

### Capas por servicio

Cada microservicio de negocio sigue la misma organización por capas. El gateway solo configura rutas y seguridad, sin dominio ni base de datos propia.

```mermaid
flowchart TD
    HTTP[Petición HTTP] --> CTRL[controller<br/>rutas, validación, delegación]
    CTRL --> SVC[service<br/>reglas de negocio, transacciones,<br/>clientes de otros servicios]
    SVC --> REPO[repository<br/>consultas JPA / SQL]
    REPO --> DB[(MySQL)]
    SVC -.-> DTO[dto<br/>entrada, salida, contratos]
    CTRL -.-> DTO
    SVC -.-> EXC[exception<br/>errores a respuestas HTTP]
    CTRL -.-> EXC
    REPO -.-> MODEL[model<br/>entidades y datos persistidos]
```

| Paquete | Responsabilidad |
| :--- | :--- |
| `model` | Modelo de Datos y declarativa de validaciones |
| `dto` | Datos y validaciones de entrada, respuestas y contratos entre servicios |
| `exception` | Conversión de errores a respuestas HTTP |
| `repository` | Consultas JPA o SQL y persistencia |
| `service` | Reglas de negocio, transacciones y clientes de otros servicios |
| `controller` | Rutas HTTP, validación y delegación al servicio |
| `config` | Seguridad, filtros, CORS, OpenAPI e inicialización |

---

## Servicios y puertos

| Servicio Compose | Contenedor | Puerto local | Base MySQL / puerto local |
| :--- | :--- | :--- | :--- |
| `api-gateway` | `ferrefix-gateway` | `8080` | — |
| `ms-auth` | `ferrefix-ms-auth` | `8081` | `ferrefix_auth` / `3306` |
| `ms-catalogo` | `ferrefix-ms-catalogo` | `8082` | `ferrefix_catalogo` / `3307` |
| `ms-ordenes` | `ferrefix-ms-ordenes` | `8083` | `ferrefix_ordenes` / `3308` |
| `ms-arriendos` | `ferrefix-ms-arriendos` | `8084` | `ferrefix_arriendos` / `3309` |

Los puertos publicados están ligados a `127.0.0.1` (localhost). Cada MySQL conserva su volumen y usuario propio.

Los servicios usan los mismos puertos dentro de Docker y en localhost: `8080–8084`.

---

## Seguridad: propagación de JWT

La autenticación usa correo y contraseña con sesiones JWT. El flujo de autenticación y Token Relay (propagación del token en los encabezados de las peticiones HTTP) es el siguiente:

```mermaid
sequenceDiagram
    autonumber
    participant C as Cliente
    participant GW as API Gateway
    participant AUTH as ms-auth
    participant MS as Microservicio (catálogo/órdenes/arriendos)
    C->>GW: POST /api/v1/auth/login (correo, contraseña)
    GW->>AUTH: Reenvía login
    AUTH-->>C: JWT firmado
    C->>GW: Petición + Authorization: Bearer <JWT>
    GW->>MS: Reenvía petición con header Authorization
    MS->>AUTH: Consulta perfil con el token
    AUTH-->>MS: Perfil y roles tras validar JWT
    MS->>MS: Autoriza según el perfil
    MS-->>GW: Respuesta
    GW-->>C: Respuesta
```

**Puntos clave:**

- El gateway enruta y propaga el header `Authorization` hacia el servicio destino.
- Auth firma y valida los JWT; los otros microservicios consultan a Auth para obtener el perfil y aplicar permisos.
- El `JWT_SECRET` se define en `.env` como Base64 de al menos 32 bytes aleatorios y se entrega a Auth.

---

## Prueba en Ejecución

### 1. Configurar `.env`

Desde la carpeta `ferrefix-backend`, copiar la plantilla sin sobrescribir un `.env` existente:

```powershell
if (!(Test-Path .env)) { Copy-Item .env.example .env }
```

Completar las siguientes variables en `.env`:

- `DB_PASSWORD`, `CATALOGO_DB_PASSWORD`, `ORDENES_DB_PASSWORD`, `ARRIENDOS_DB_PASSWORD`
- `MYSQL_ROOT_PASSWORD`
- `JWT_SECRET` (Base64 de 32 bytes aleatorios)
- `JWT_ACCESS_TOKEN_TTL` (opcional, `8h` por defecto; vigencia del token)
- `SEED_*` (contraseñas de las cuentas iniciales)

Las tres contraseñas `SEED_*_PASSWORD` deben tener al menos 12 caracteres y un máximo de 72 bytes. Para generar el JWT secret en PowerShell y copiar el resultado a `JWT_SECRET`:

```powershell
$bytesJwt = New-Object byte[] 32
$generadorJwt = [System.Security.Cryptography.RandomNumberGenerator]::Create()
$generadorJwt.GetBytes($bytesJwt)
$generadorJwt.Dispose()
[Convert]::ToBase64String($bytesJwt)
```

No subir `.env` al repositorio. Si ya existen volúmenes MySQL, conservar sus contraseñas: modificar `.env` no cambia las credenciales almacenadas en las bases.

### 2. Generar los JAR

Con Java 21 instalado, sin ejecutar tests (DskipTests):

```powershell
.\empaquetar.bat
```

El script compila `auth`, `catalogo`, `ordenes`, `arriendos` y `api-gateway`. Detiene el proceso si alguno falla. Omite las pruebas; para ejecutar las pruebas de Catálogo, entrar en `catalogo` y ejecutar `.\mvnw.cmd test`.

### 3. Levantar con Docker

En una instalación nueva, iniciar Docker y ejecutar:

```powershell
docker compose up --build -d
```

Cada `Dockerfile` usa `eclipse-temurin:21-jre` y copia el JAR de su propia carpeta `target`. Docker no compila Java: después de cambiar código, vuelve a generar el JAR antes de reconstruir la imagen.

### 4. Verificar

- **Productos:** `http://localhost:8080/api/v1/catalogo/productos`
- **Estado:** `docker compose ps -a`
- **Logs:** `docker compose logs --tail=80`
- **Swagger:** `http://localhost:8080/swagger-ui/index.html`, tras configurar `API_DOCS_ENABLED=true` y recrear los contenedores.

### 5. Levantar el frontend

Mantener `ferrefix-ui` junto a `ferrefix-backend`. Desde `ferrefix-ui`:

```powershell
if (!(Test-Path .env)) { Copy-Item .env.example .env }
npm ci
npm run dev -- --port 5173 --strictPort
```

La plantilla usa `VITE_API_URL=/api/v1` y `VITE_MEDIA_URL=/media`. Vite reenvía esas rutas a `http://localhost:8080`. Abrir `http://localhost:5173`.

### 6. Comprobar los flujos

Desde `ferrefix-backend`, ejecutar la comprobación HTTP de lectura, CORS y rechazo de acceso anónimo:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\comprobar-local.ps1
```

Después verificar en el navegador con las cuentas configuradas en `.env`:

- Catálogo de productos y máquinas, filtros y carga de imágenes.
- Registro, login de cliente y administrador, edición de perfil y cierre de sesión.
- Gestión de productos y subida de una imagen como administrador; comprobarla después de reiniciar los contenedores.
- Carrito, creación y consulta de pedidos, cotizaciones y arriendos.
- Inicio y retorno de pago Webpay en integración, incluyendo cancelación. Este flujo requiere conexión a Transbank.
- El cliente no debe poder ejecutar operaciones de administrador.

El script comprueba solamente los endpoints indicados; no certifica los flujos de escritura o pago. Para las pruebas del frontend, ejecutar `npm test`, `npm run build` y `npm run lint` desde `ferrefix-ui`.

Para detener conservando datos: `docker compose stop`. No usar `down -v` para reiniciar: elimina los volúmenes.

---

## Catálogo inicial de 30 productos

La migración `catalogo-011-catalogo-inicial-30` deja 30 productos iniciales activos tanto en una base nueva como al actualizar una base con la carga original de 100. Conserva 17 productos originales y desactiva el pack de tornillos. Completa el catálogo con estos 13 productos de la carga adicional:

- Martillo de uña de 16 oz.
- Alicate universal de 8 pulgadas.
- Llave ajustable de 10 pulgadas.
- Huincha de medir de 5 m.
- Nivel de burbuja de 60 cm.
- Serrucho manual de 20 pulgadas.
- Cinta aisladora negra de 18 mm × 10 m.
- Cinta de teflón de 12 mm × 10 m.
- Adhesivo para PVC de 250 ml.
- Brocha plana de 2 pulgadas.
- Rodillo de pintura de 23 cm.
- Bandeja para pintura de 25 cm.
- Yeso en polvo de 5 kg.

Los adicionales ya incluyen precio, stock, presentación y descripción con ficha técnica. La migración `catalogo-012-imagenes-productos` asigna las 13 fotografías WebP guardadas en `media/productos`. Los otros 70 productos iniciales quedan inactivos, sin borrar sus registros. No se modifican los productos creados desde Administración ni los cambios de precio o stock. Si ya habías desactivado alguno de los 30 seleccionados, se respeta esa decisión; el total visible también puede variar por tus productos propios.

Para aplicar, recompilar Catálogo con `.\mvnw.cmd package -DskipTests` desde `catalogo` y ejecutar `docker compose up -d --build ms-catalogo` desde `ferrefix-backend`. Liquibase aplica la migración una sola vez al iniciar. No requiere borrar bases ni volúmenes ni modificar los changesets anteriores.

## Almacenamiento multimedia

- Las nuevas fotos de las cuatro máquinas de arriendo están en `media/maquinarias`. La migración de Arriendos `004-imagenes-maquinas` actualiza sus rutas sin modificar las migraciones anteriores. Para aplicar ambas asignaciones, recompilar Catálogo y Arriendos con `.\mvnw.cmd package -DskipTests` dentro de cada módulo y ejecutar `docker compose up -d --build ms-catalogo ms-arriendos` desde el backend. Las rutas funcionan con el montaje de `media` del gateway existente.
- Compose monta directamente `ferrefix-backend/media` en Catálogo y en el gateway. Las tarjetas generadas y las imágenes subidas aparecen en `media/productos` de tu PC y el gateway las sirve bajo `/media`.
- Al actualizar desde la configuración anterior, `media-init` copia los archivos del volumen `catalogo-imagenes` a la carpeta local sin sobrescribir los que ya existen. Se conserva ese volumen para recuperar las imágenes anteriores.
- Después de generar los JAR con `.\empaquetar.bat`, ejecutar `docker compose up -d --build --force-recreate media-init ms-catalogo api-gateway` desde la carpeta del backend. Las bases MySQL siguen usando sus volúmenes habituales.

## Publicidades del Home

En Administración → Generadores se crean y editan bloques de publicidad. Cada bloque contiene un banner y hasta cuatro tarjetas de producto con sus precios y descuentos visuales.

1. Crear una publicidad con título, subtítulo, enlace interno y orden de aparición. El diseño «Cartel» muestra texto grande sobre el fondo publicitario; los diseños originales conservan las imágenes de Protección y Maderas.
2. Guardarla desactivada mientras se preparan las tarjetas. Seleccionar el bloque y usar el generador de tarjetas que aparece debajo para guardar cada una de sus cuatro posiciones.
3. Marcar «Mostrar en el Home» y guardar para publicar el bloque completo. Desmarcarlo y guardar para ocultarlo sin borrar sus tarjetas.

La configuración se guarda en MySQL de Catálogo. El Home carga las publicidades al abrir la aplicación y al volver a enfocar la ventana; los cambios guardados en la misma ventana se reflejan inmediatamente. Los descuentos del generador son parte de la imagen publicitaria y no modifican el precio del catálogo ni el importe cobrado.

La migración `catalogo-009-publicidades-home` crea los bloques originales activos y conserva las ofertas existentes dentro de Maderas. No requiere borrar las bases ni los volúmenes. Después de actualizar el código, recompilar Catálogo y reconstruir su imagen para aplicar la migración al arrancar.

La API permite lectura pública con `GET /api/v1/catalogo/publicidades`; crear y editar requiere administrador mediante `POST` en la misma ruta y `PUT /api/v1/catalogo/publicidades/{id}`. Las rutas de ofertas aceptan `?publicidad={id}` para indicar el bloque; el valor predeterminado sigue siendo `maderas`.

### Conservar las publicidades como Home inicial

Después de guardar los banners y sus tarjetas, pulsar **Guardar como Home inicial** en Generadores. Esto crea o actualiza `media/home/publicidades.json` con los textos, tamaños, orden, enlaces, estado activo y referencias a las imágenes de todas las publicidades. El cartel conserva su título y subtítulo como texto editable; sus datos quedan en ese archivo, sin convertirlo en una imagen plana.

Para incluir ese Home en el repositorio, guardar tanto `media/home/publicidades.json` como las imágenes referenciadas de `media/productos/`. El archivo contiene solamente publicidades; no exporta usuarios, contraseñas, pedidos ni datos de clientes.

La migración `catalogo-010-home-inicial` permite importar esa configuración una sola vez en una base nueva que conserva los bloques originales. Si la base ya tiene tarjetas o publicidades personalizadas, mantiene sus datos actuales. Los reinicios posteriores conservan las modificaciones realizadas desde Administración. Sin archivo inicial se mantienen Protección y Maderas.

Mientras actualices el Home, vuelve a pulsar **Guardar como Home inicial** después de guardar tus cambios para actualizar la copia que irá en el repositorio. No es necesario borrar volúmenes ni bases de datos.

---

## Estructura del código

```text
ferrefix/
├── auth/            # ms-auth
├── catalogo/        # ms-catalogo
├── ordenes/         # ms-ordenes
├── arriendos/       # ms-arriendos
├── api-gateway/     # gateway Spring para ejecución local
├── empaquetar.bat   # construcción
└── docker-compose.yaml # orquestador local
```

Microservicios: `application.properties`. Gateway: `application.yml`.
