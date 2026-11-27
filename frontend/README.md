# El Sabio Refranero

Aplicación Angular autónoma para jugar en el navegador. Las partidas y los
refranes se resuelven localmente: no hace falta iniciar ni desplegar el backend
Java, una base de datos o un servicio externo.

## Requisitos

- Node.js compatible con Angular 22
- npm

## Desarrollo local

Desde esta carpeta (`frontend`):

```bash
npm ci
npm start
```

Abre <http://localhost:4200/>. Angular CLI sirve la aplicación y aplica el
fallback de rutas; no se necesita Docker ni `docker-compose`.

## Producción y hosting estático

```bash
npm ci
npm run build
```

Los archivos listos para publicar quedan en `dist/frontend/browser/`. Publica
esa carpeta en un hosting estático y configura el fallback de navegación de la
SPA para que las rutas desconocidas, como `/sabio`, `/riddles` y `/bingo`,
sirvan `index.html`.

## Publicación en GitHub Pages

El workflow `.github/workflows/deploy-pages.yml` compila y publica la aplicación
automáticamente al hacer push a `master` o al ejecutarlo manualmente desde
GitHub Actions. Genera el build con la ruta base del repositorio y copia
`index.html` como `404.html` para que las rutas de Angular funcionen al abrirlas
directamente.

En GitHub, selecciona **Settings → Pages → Build and deployment → GitHub
Actions**. Tras finalizar correctamente el workflow, la aplicación estará en
<https://domingomir2.github.io/el-sabio-refranero/>.

## Pruebas

```bash
npm test -- --watch=false
```

## Datos y modos de juego

`src/app/core/data/proverbs.seed.json` es la fixture del navegador extraída de
la migración SQL `backend/src/main/resources/db/migration/V2__seed_proverbs.sql`.
Contiene por separado las 180 filas de refranes y las 540 opciones originales.
Se preservan los valores de origen, incluido el texto de respuesta de ID 41
(`A donde va the gente.`) y sus tres opciones tal como están almacenadas.

Los modos disponibles son el tablero del Sabio, Adivinanzas y Bingo. El dado,
la selección aleatoria, la validación de respuestas y las partidas multijugador
se ejecutan en el navegador.
