# calculos.ricardosanjur.com — Plataforma Web de Topografía, Geodesia y Planos ANATI (Panamá)

Aplicación web profesional **100% estática (sin servidor)** diseñada para topógrafos e ingenieros civiles en Panamá: calculadora gráfica COGO sobre imagen satelital y hojas cartográficas oficiales **IGN Tommy Guardia 1:25,000**, generador de **Planos ANATI (PDF Vectorial y DXF AutoCAD AC1015 + Imágenes `.ZIP`)**, enlaces compartibles interactivos y suite de **7 calculadoras geodésicas y GNSS**.

> 📘 **¿Buscas la guía paso a paso?** Lee el [**Manual Completo de Usuario (`MANUAL.md`)**](MANUAL.md) o haz clic en el botón **`❓ Ayuda`** dentro de la aplicación.

---

## ✨ Funcionalidades Principales

### 1. Poligonal y Dibujo COGO Interactivo
- Coordenada inicial manual o capturada con un clic en el mapa.
- Ingreso de tramos por **Rumbo y Distancia**, **Azimut**, **Coordenadas (E, N, Z)** o **dibujo directo sobre imagen satelital / IGN** con edición de vértices por arrastre.
- Cierre de polígono, cálculo de área (`m²`, `Hectáreas`, `Acres`, formato oficial ANATI `HAS + m²`), perímetro y ajuste por **Bowditch (Regla de la Brújula)**.
- **Suite COGO**: Inverso, Directo/Radiación, Intersecciones (Rumbo–Rumbo, Dist.–Dist., Rumbo–Dist.), Estación/Offset, Subdivisión de línea, Curva Horizontal Simple, Giro/Traslado, **División de Lotes en áreas iguales** y **Ajuste Helmert 2D**.

### 2. Mosaico IGN Tommy Guardia (56 Hojas de Chiriquí en Alta Resolución)
- **56 hojas oficiales 1:25,000 WGS84** reprocesadas a **`3600 × 2418 px`** con amarre sub-métrico sobre la cuadrícula UTM de 1 km y corrección de convergencia de meridianos.
- Botón **`🎯 Auto IGN`** para detectar y activar automáticamente la(s) hoja(s) exacta(s) donde está el levantamiento.
- Control de opacidad en vivo y cargador de nuevas hojas PDF/JPG/PNG (persistidas localmente en IndexedDB).

### 3. Planos Oficiales ANATI (PDF Vectorial + DXF AutoCAD `.ZIP`)
- Lámina oficial **`620 × 470 mm`** con **SELLO / REVISION** exacto de `10 × 10 cm`, múltiples propietarios y adquirientes con rol y cédula, escalas oficiales ANATI, **`DETALLE DE AREAS:`** en formato resta, notas técnicas con Plano de Referencia y Fecha de Aprobación.
- **Colindantes y Calles**: dibujo a escala real de ancho de servidumbre, rodadura y material (`Asfalto`, `Concreto`, `Tierra`, etc.) y rótulos de fincas colindantes (`Folio Real`, `Código de Ubicación`, `Propiedad de`).
- **Localización Regional** (`1:25,000` / `1:40,000`) y **Detalle de Amarre** (`1:10,000` / `1:15,000`) con vértices numerados, 2 intersecciones viales y prevención automática de traslapes entre leyendas y flechas.
- **Paquete CAD `.ZIP` (*eTransmit*)**: exporta **DXF AutoCAD `AC1015` (R2000+)** (Model Space 1:1 UTM + `Layout1`) junto con las imágenes JPG de Regional y Amarre vinculadas automáticamente (`IMAGE`/`IMAGEDEF`).

### 4. Guardado Local y Enlaces Compartibles sin Servidor
- **`💾 Mis Planos`**: biblioteca local (`localStorage`) + exportación/importación de respaldos `.topo.json`.
- **`🔗 Compartir Link`**: comprime el levantamiento completo en la URL (`#p=z...`) con envío directo a WhatsApp para que cualquier persona lo inspeccione dinámicamente en el mapa.

### 5. Suite de 7 Calculadoras Geodésicas y GNSS
1. **UTM ↔ Geográficas (Lat/Lon)**
2. **Geocéntricas ECEF (`X, Y, Z`) ↔ UTM**
3. **Transformación de Datum `NAD27 ↔ WGS84`** (Panamá `EPSG:1171`, Zona del Canal `EPSG:1170`, CONUS, Custom)
4. **Grados Decimales (`DD`) ↔ Sexagesimales (`G° M' S"`)**
5. **Calendario GPS / GNSS** (DOY, GPS Week, SOW, JD/MJD, RINEX/SP3)
6. **Ajuste Helmert 2D (Local → Oficial UTM)** por Mínimos Cuadrados
7. **Factor de Escala Combinado (CSF)** + conversor por lotes `UTM ↔ Terreno`

---

## 🛠️ Uso Local y Arquitectura

Sitio **100% estático** (HTML5 + CSS3 + JavaScript modular sin bundler ni backend):
- Abre `index.html` o sirve la carpeta con cualquier servidor HTTP estático.
- Consulta el [**Manual de Usuario (`MANUAL.md`)**](MANUAL.md) para guías detalladas y preguntas frecuentes.

## Despliegue

- **Build**: `bash scripts/build.sh` genera `./public` (ignorado por git) copiando `index.html`, `css/`, `js/`, `assets/`, `ejemplo_panama.csv`, `robots.txt`, `_headers` y `MANUAL.md`.
- **Cloudflare Worker**: `wrangler.jsonc` define un Worker de solo assets estáticos (`./public`) con dominio personalizado `calculos.ricardosanjur.com`.
- **CI/CD**: el workflow `.github/workflows/deploy.yml` construye, verifica y despliega en cada push a `main` (o manualmente con `workflow_dispatch`), y luego ejecuta un smoke test.
- **Secrets de GitHub requeridos**:
  - `CLOUDFLARE_API_TOKEN`: permisos Workers Scripts: Edit, Zone / Workers Routes: Edit y Zone DNS: Edit sobre `ricardosanjur.com`.
- **Prueba local**: `bash scripts/build.sh && npx wrangler dev`.
