# El Sabio Refranero — contexto del proyecto web

## Propósito y alcance

El Sabio Refranero es una aplicación web en español para jugar y aprender con
refranes. La interfaz publicada es una SPA (single-page application) hecha con
Angular y pensada para uso en navegador, con diseño mobile-first.

La aplicación que se publica en GitHub Pages es el proyecto `frontend/`. Sus
partidas, selección de refranes, opciones y validación se resuelven en el
navegador a partir de datos incluidos en el propio bundle. No necesita ejecutar
el backend Java, una base de datos, Docker ni un servicio HTTP externo.

El repositorio también contiene `backend/` y archivos de base de datos. Son
parte del repositorio, pero el workflow de GitHub Pages no los compila ni los
despliega y el frontend actual no consume sus endpoints.

## Arquitectura web

- **Arranque:** `frontend/src/main.ts` inicia Angular con `bootstrapApplication`.
- **Raíz:** `frontend/src/app/app.ts` y `app.html` proporcionan el
  `RouterOutlet`.
- **Configuración:** `app.config.ts` registra el router y los listeners globales
  de errores.
- **Navegación:** `app.routes.ts` monta un `LayoutComponent` con páginas hijas.
- **Layout común:** `layout/` contiene la cabecera, selector de jugadores y
  navegación inferior.
- **Funcionalidades:** `features/` contiene las páginas y componentes de cada
  modo de juego.
- **Lógica y datos compartidos:** `core/services/`, `core/models/` y
  `core/data/`.
- **Estilos:** cada componente tiene SCSS propio; `frontend/src/styles.scss`
  define estilos y variables globales.

Los componentes de página usan la sintaxis standalone de Angular. El
`GameComponent` de `features/game/game.component.*` es una implementación
antigua/no conectada: no aparece en las rutas. La página activa de ese modo es
`SabioGameComponent`.

## Rutas y navegación

Las rutas activas, todas bajo el layout compartido, son:

| Ruta | Página | Comportamiento |
|---|---|---|
| `/` | Redirección a `/home` | Entrada de la SPA. |
| `/home` | Inicio | Presenta y enlaza los tres modos. |
| `/sabio` | El Sabio Refranero | Tablero de recorrido con dado, jugadores y retos. |
| `/riddles` | Adivinanzas | Completar refranes escribiendo una respuesta. |
| `/bingo` | Bingo Refranero | Cartón 3×3 con refranes y extracción aleatoria. |
| Cualquier ruta desconocida | Redirección a `/home` | Capturada por la ruta comodín. |

El layout ofrece enlaces inferiores a Inicio, El Sabio, Adivinanzas y Bingo. Su
selector admite de 1 a 4 jugadores; el valor se conserva en un signal de
`PlayerService` en memoria y se comparte con el modo El Sabio.

## Funcionalidades visibles

### Inicio

`HomeComponent` muestra el nombre, el logo (`frontend/public/sabio.png`) y una
tarjeta por modo. Al seleccionar una, navega a `/sabio`, `/bingo` o `/riddles`.

### El Sabio Refranero

`SabioGameComponent` implementa un juego por turnos en un tablero de 48
posiciones numeradas de 0 (salida) a 47 (meta).

1. Cada jugador empieza en la salida. El botón tira un dado local de seis caras
   y suma su valor a la posición actual.
2. Para llegar a la meta se requiere caer exactamente en la casilla 47; si la
   tirada la sobrepasa, el jugador permanece en su posición.
3. Las casillas especiales activan un modal con un refrán y sus opciones de
   continuación. Acertar permite conservar el avance; fallar devuelve al
   jugador a la posición previa a la tirada.
4. Después de resolver el movimiento o reto, pasa el turno al siguiente
   jugador. El juego admite de 1 a 4 jugadores.
5. Al ganar se bloquea el dado y se habilita el control de reinicio. El selector
   global de jugadores también permite cambiar entre 1 y 4 participantes; ese
   cambio reinicializa la partida y sus posiciones.

`CardModalComponent` gestiona selección de una opción, comprobación, feedback y
continuación. Los retos se construyen localmente a partir de la fixture.

### Adivinanzas

`RiddlesComponent` carga una tanda aleatoria de cinco refranes. Presenta el
texto, permite escribir una respuesta y muestra el resultado con la respuesta
correcta si falla. Una respuesta correcta suma 10 puntos. El botón de siguiente avanza por la tanda; al terminar,
carga otra. La puntuación se mantiene mientras el componente está activo, pero
no se guarda al salir de la ruta o recargar.

El modelo de refrán contempla una pista opcional, pero el servicio actual no la
rellena desde la fixture, así que no hay pistas disponibles en los datos
incluidos.

### Bingo Refranero

`BingoBoardComponent` genera un cartón de nueve refranes en una cuadrícula 3×3.
El botón de extracción elige refranes aleatorios sin repetir los ya extraídos
en esa partida; se muestra el actual y se conserva el historial internamente.
El último refrán extraído se resalta si está en el cartón.

El marcado de celdas es manual: el usuario hace clic en una celda para marcarla
o desmarcarla. Completar una fila o columna comunica «¡LÍNEA!» y completar las
nueve celdas comunica «¡BINGO!» y desactiva nuevas extracciones. La línea no se
marca automáticamente al extraer su refrán.

El botón «Nuevo Cartón» reinicia el estado y solicita otros nueve refranes.

## Datos y reglas compartidas

`frontend/src/app/core/data/proverbs.seed.json` es la fuente de datos compilada
con la web. Contiene **180 refranes** y **540 opciones**. La fixture conserva
los registros de origen de la migración
`backend/src/main/resources/db/migration/V2__seed_proverbs.sql`; no se consulta
esa migración durante la ejecución del frontend.

Cada refrán de la fixture tiene `id`, `text`, `correct_answer` y `series_type`.
Las opciones tienen `id`, `proverb_id` y `option_text`. `ProverbService`
convierte los nombres de campos a `Proverb`, entrega copias de los objetos,
baraja en memoria y puede filtrar refranes por serie.

La validación de respuestas de Adivinanzas:

- ignora diferencias de mayúsculas/minúsculas y espacios repetidos;
- elimina puntuación final;
- acepta tanto la respuesta completa como la última palabra de la respuesta;
- no modifica el texto original de los datos.

Los retos de El Sabio eligen un refrán aleatorio y barajan sus opciones. El
dado, los tableros, las posiciones, las marcas de Bingo, los turnos y la
puntuación viven en memoria del navegador; no se persisten al recargar o cerrar
la página.

## Mapa de archivos relevantes

```text
frontend/
├── package.json                 # Scripts y dependencias Angular
├── angular.json                 # Build, servidor local, assets y tests
├── public/
│   ├── favicon.ico
│   └── sabio.png
└── src/
    ├── main.ts                  # Bootstrap de Angular
    ├── index.html               # Documento HTML y metadatos en español
    ├── styles.scss              # Estilos y variables globales
    └── app/
        ├── app.ts / app.html    # Componente raíz y RouterOutlet
        ├── app.config.ts        # Proveedores de Angular y router
        ├── app.routes.ts        # Rutas de la SPA
        ├── layout/              # Cabecera, selector y navegación inferior
        ├── features/
        │   ├── home/            # Página de selección de modo
        │   ├── bingo/           # Cartón y extracción de Bingo
        │   ├── riddles/         # Adivinanzas y puntuación
        │   └── game/
        │       ├── sabio-game.component.* # Juego activo del tablero
        │       ├── card-modal/  # Reto de completar un refrán
        │       └── game.component.*       # Componente antiguo, sin ruta activa
        └── core/
            ├── data/proverbs.seed.json    # Refranes y opciones locales
            ├── models/                    # Tipos de refrán, tarjeta y partida
            └── services/                  # Datos, lógica de juego y jugadores

.github/workflows/deploy-pages.yml # Build y publicación de GitHub Pages
backend/                           # Backend Java separado; no usado por Pages
```

Los componentes de features suelen mantener juntos sus archivos `.ts`, `.html`
y `.scss`. Los tests unitarios relevantes están junto a la aplicación y los
servicios (`*.spec.ts`).

## Build y publicación

El workflow `.github/workflows/deploy-pages.yml`:

1. Se ejecuta al hacer push a `master` o manualmente con `workflow_dispatch`.
2. Usa Node.js 22, instala dependencias con `npm ci` desde `frontend/` y
   compila con `npm run build -- --base-href /el-sabio-refranero/`.
3. Copia el `index.html` generado como `404.html` para que GitHub Pages devuelva
   la SPA al abrir directamente una ruta del cliente.
4. Publica `frontend/dist/frontend/browser/` mediante GitHub Pages.

La URL configurada en el README del frontend es
<https://domingomir2.github.io/el-sabio-refranero/>. En GitHub Pages debe estar
seleccionado GitHub Actions como origen de publicación.

Para desarrollo local, desde `frontend/`:

```bash
npm ci
npm start
```

Para compilar o ejecutar las pruebas:

```bash
npm run build
npm test -- --watch=false
```

La salida estática se genera en `frontend/dist/frontend/browser/`. Si se publica
en otro hosting con rutas de cliente, el hosting debe servir `index.html` como
fallback para esas rutas y el `base-href` debe corresponder al prefijo de URL
utilizado.

## Orientación para cambios futuros

- Para cambiar una ruta o su página, revisar `app.routes.ts`, el componente de
  `features/` correspondiente y la navegación de `layout/`.
- Para modificar reglas o selección de refranes compartidas, revisar
  `core/services/proverb.service.ts`, `core/services/game.service.ts` y los
  modelos antes de cambiar una pantalla.
- Para editar el contenido de juego incluido en producción, cambiar la fixture
  local y mantener la relación entre refranes y opciones por `proverb_id`.
- No añadir llamadas al backend por asumir que el Java es requisito de la web:
  no se importa `HttpClient` ni se configuran URLs de API en el frontend actual.
- No confundir `GameComponent` con el juego publicado: la ruta `/sabio` usa
  `SabioGameComponent`.
- No asumir guardado de partidas, cuentas, autenticación, sincronización entre
  dispositivos ni persistencia local: no están implementados en este frontend.
