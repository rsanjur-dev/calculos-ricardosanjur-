# 📘 Manual Oficial de Usuario — `calculos.ricardosanjur.com`

**Plataforma Web de Topografía, Geodesia y Planos ANATI para Panamá**

> Diseñada para que cualquier topógrafo o ingeniero civil —desde trabajo rápido en campo hasta entrega oficial de planos ante ANATI y edición en AutoCAD/Civil 3D— pueda calcular, dibujar, georreferenciar, compartir y exportar sus levantamientos directamente desde el navegador, **100% gratis, privado y sin instalar software**.

---

## 📑 Índice de Contenidos

1. [Guía de Inicio Rápido (en 3 minutos)](#1-guía-de-inicio-rápido-en-3-minutos)
2. [Conociendo la Interfaz Estilo AutoCAD](#2-conociendo-la-interfaz-estilo-autocad)
3. [Cómo Ingresar o Dibujar un Levantamiento](#3-cómo-ingresar-o-dibujar-un-levantamiento)
4. [Herramientas COGO Avanzadas](#4-herramientas-cogo-avanzadas)
5. [Mosaico de Hojas IGN Tommy Guardia (1:25,000)](#5-mosaico-de-hojas-ign-tommy-guardia-125000)
6. [Generación de Planos ANATI (PDF Vectorial y DXF + Imágenes .ZIP)](#6-generación-de-planos-anati-pdf-vectorial-y-dxf--imágenes-zip)
7. [Colindantes, Calles y Servidumbres Viales](#7-colindantes-calles-y-servidumbres-viales)
8. [Guardar Planos y Compartir por Enlace Interactivo](#8-guardar-planos-y-compartir-por-enlace-interactivo)
9. [Suite de Calculadoras Geodésicas y GNSS](#9-suite-de-calculadoras-geodésicas-y-gnss)
10. [Preguntas Frecuentes (FAQ) y Solución de Problemas](#10-preguntas-frecuentes-faq-y-solución-de-problemas)

---

## 1. Guía de Inicio Rápido (en 3 minutos)

1. **Elige tu sistema de coordenadas** en la barra superior:
   - `UTM WGS84 · Zona 17N (Panamá)` — Chiriquí, Bocas del Toro, Veraguas, Azuero, Coclé, Colón, Panamá Oeste y Ciudad de Panamá.
   - `UTM WGS84 · Zona 18N (Panamá Este / Darién)` — Panamá Este, Guna Yala y Darién.
   - `Sistema Local (Plano CAD)` — Coordenadas arbitrarias de Estación Total (sin mapa satelital).
2. **Carga tu polígono** de cualquiera de estas 4 maneras:
   - **Dibujar sobre el satélite**: pulsa **`Dibujar en Mapa`** en la cinta superior, haz clic en cada esquina del lote y pulsa **Terminar** (o doble clic).
   - **Por Rumbo/Azimut y Distancia**: fija el punto `1` en el panel izquierdo y agrega cada tramo (`N 45 30 15 E`, distancia en metros).
   - **Importar CSV/TXT**: pulsa **`Importar CSV/TXT`** y arrastra el archivo de tu Estación Total o GNSS (`PNEZD`, `PENZD`, `NEZ`, `ENZ`).
   - **Probar con el ejemplo**: pulsa **`Ejemplo`** para cargar un lote real en David, Chiriquí.
3. **Activa la hoja cartográfica IGN**: pulsa **`🎯 Auto IGN`** sobre el mapa para encender automáticamente la hoja Tommy Guardia 1:25,000 exacta de tu dibujo.
4. **Exporta tu plano ANATI**: pulsa **`Plano DXF / PDF`**, llena los datos de la finca y elige:
   - **`Descargar PDF (Plano ANATI)`** → Lámina lista para imprimir/revisar con *Localización Regional* y *Detalle de Amarre*.
   - **`Descargar DXF + Imágenes (.ZIP)`** → Paquete listo para **AutoCAD / Civil 3D** con `Layout1` armado e imágenes referenciadas.

---

## 2. Conociendo la Interfaz Estilo AutoCAD

La pantalla está organizada en un encabezado de **2 niveles**:

- **Nivel 1 (Barra de Proyecto)**:
  - **Módulos**: alterna entre **`COGO Gráfico`** (dibujo, mapa y planos) y **`Calculadoras`** (7 calculadoras geodésicas/GNSS).
  - **Nombre del plano**: usado automáticamente al guardar y al nombrar archivos `.pdf`, `.dxf`, `.zip` y `.topo.json`.
  - **Proyección**: `UTM 17N`, `UTM 18N` o `Sistema Local`.
  - **Utilidades**: idioma **`EN / ES`**, tema **Claro (para campo bajo el sol) / Oscuro (CAD)** y botón **`❓ Ayuda`**.
- **Nivel 2 (Cinta de Herramientas CAD)**:
  - **ARCHIVO**: `Mis Planos`, `Importar CSV/TXT`, `Ejemplo`, `Limpiar`.
  - **DIBUJO**: `Dibujar en Mapa` (trazo interactivo) y `Editar Puntos` (arrastrar vértices en vivo sobre el mapa).
  - **SALIDA**: `Compartir Link` y `Plano DXF / PDF`.
- **Mapa Interactivo (derecha)**:
  - Cambia el mapa base en cualquier momento: **Satelital**, **Híbrido**, **StreetMap**, **Topo** o **Plano CAD**.
  - Barra inferior con coordenadas **Este (E)**, **Norte (N)** y **Lat/Lon** en vivo bajo el cursor.

---

## 3. Cómo Ingresar o Dibujar un Levantamiento

### A. Ingreso por Rumbo, Azimut o Coordenadas (`Poligonal`)
1. En **1. Coordenada Inicial**, escribe el Este y Norte del punto `1` (o pulsa **`📍 Elegir en mapa`** para capturarlo con un clic) y presiona **Establecer Punto Inicial**.
2. En **2. Agregar Tramo**, elige el modo:
   - **Rumbo**: selecciona cuadrante (`N/S` y `E/W`) + grados, minutos y segundos, o escribe en la entrada rápida (ej. `N 45 30 15 E` o `S 12°05'30" W`) y la distancia en metros.
   - **Azimut**: ángulo desde el Norte (`0°` a `360°`) y distancia.
   - **E, N**: ingreso directo de coordenadas Este, Norte y Cota Z.
3. Activa **`Cerrar polígono`** para calcular automáticamente **Área** (`m²`, `Hectáreas`, `Acres`), **Perímetro** y el **Cuadro de Datos de Campo**.

### B. Dibujo y Edición Directa sobre el Mapa
- **`Dibujar en Mapa`**: haz clic sobre los linderos en la imagen satelital o sobre la hoja IGN. Al terminar, el sistema cierra el polígono y genera rumbos, distancias y cuadro de datos al instante.
- **`Editar Puntos`**: activa el modo arrastre para mover cualquier vértice (`1, 2, 3...`) y ajustar el polígono viendo el área actualizarse en tiempo real.

### C. Importación de Puntos (`Importar CSV/TXT`)
- Soporta archivos `.csv` o `.txt` separados por coma, punto y coma, tabulador o espacios.
- Formatos compatibles: **`PNEZD`** (Punto, Norte, Este, Cota, Desc.), **`PENZD`**, **`NEZ`**, **`ENZ`**, **`NE`** y **`EN`**.
- También puedes pegar texto copiado directamente desde Excel.

### D. Ajuste de Cierre (Regla de la Brújula / Bowditch)
- En la sección **Poligonal y Superficie**, pulsa **`Ajuste Bowditch (Cierre)`** para calcular el error lineal (`ΔE`, `ΔN`), la relación de precisión (`1 : X,XXX`) y compensar proporcionalmente los vértices de la poligonal cerrada.

---

## 4. Herramientas COGO Avanzadas

En la pestaña **`COGO`** del panel izquierdo encontrarás 11 herramientas de gabinete:

| Herramienta | Qué hace |
|---|---|
| **Inverso** | Calcula rumbo, azimut, distancia horizontal/inclinada, `ΔE`, `ΔN`, `ΔZ` y pendiente `%` entre dos puntos. |
| **Directo / Radiación** | Calcula un nuevo punto desde una estación con rumbo/azimut y distancia. |
| **Intersección Rumbo–Rumbo** | Halla el cruce de dos direcciones desde puntos conocidos `A` y `B`. |
| **Intersección Dist.–Dist.** | Trilateración por dos radios desde `A` y `B` (permite elegir solución izquierda o derecha). |
| **Intersección Rumbo–Dist.** | Cruce de una visual desde `A` con un radio conocido desde `B`. |
| **Estación / Offset** | Crea puntos a una estación y desplazamiento lateral respecto a una línea base `A → B`, o proyecta un punto existente. |
| **Subdividir Línea** | Genera `N` segmentos iguales entre dos vértices. |
| **Curva Horizontal Simple** | Calcula elementos de replanteo vial (`Δ`, `T`, `Lc`, `C`, `E`, `M`, `PC`, `PT`) y genera puntos en arco cada `X` metros. |
| **Girar / Trasladar** | Rota el levantamiento por ángulo/rumbo o traslada todo el polígono desde un vértice base hacia un destino elegido en el mapa. |
| **División de Lotes** | Subdivide un polígono en `N` lotes de **área exactamente igual** con ángulo de corte configurable y genera cuadros de datos individuales para cada lote. |
| **Ajuste Helmert 2D** | Reproyecta un levantamiento local de Estación Total hacia coordenadas oficiales UTM usando 2 o más puntos de control. |

---

## 5. Mosaico de Hojas IGN Tommy Guardia (1:25,000)

La plataforma incluye **56 hojas oficiales georreferenciadas de Chiriquí** en alta resolución (**`3600 × 2418 px`**) con amarre sub-métrico sobre la cuadrícula UTM de 1 km y corrección de convergencia de meridianos.

- **`🎯 Auto IGN`** (botón verde junto a `Hojas IGN`): detecta automáticamente qué hoja(s) cubren tu polígono (o el centro del mapa) y activa únicamente esas hojas.
- **`🗺️ Hojas IGN`**: abre el gestor completo donde puedes:
  - Ver la hoja sugerida para tu dibujo y activarla en un clic.
  - Ajustar la **opacidad** (15%–100%) para comparar calles del IGN directamente sobre la imagen satelital.
  - Encender o ver el mosaico completo de Chiriquí.
  - **Subir nuevas hojas IGN** de cualquier provincia de Panamá en **PDF oficial o JPG/PNG** (se guardan localmente en tu navegador usando IndexedDB).

---

## 6. Generación de Planos ANATI (PDF Vectorial y DXF + Imágenes `.ZIP`)

Pulsa **`Plano DXF / PDF`** en la cinta superior para abrir el configurador oficial ANATI (formato **`620 × 470 mm`**):

### Pestaña 1: `Pie de Plano ANATI`
- **Ubicación Política**: Provincia, Distrito, Corregimiento y Lugar.
- **Datos de la Finca**: Tipo de plano (Segregación, Levantamiento, Reunión, etc.), Folio Real, Código de Ubicación y **Área Inscrita de la Finca Madre (`m²`)** (si la llenas, genera automáticamente el bloque **`DETALLE DE AREAS:`** en formato resta oficial ANATI).
- **Propietarios y Adquirientes (1 o más)**: usa **`+ Agregar Persona`** para añadir todos los propietarios o adquirientes necesarios, con su **Nombre**, **Cédula/RUC** y rol (**Propietario**, **Adquiriente** o **Propietario y Adquiriente**). Se reflejan automáticamente tanto en el cajetín como en el área de firmas.
- **Profesional Idóneo**: Título, Nombre, Cédula y Licencia (se guardan automáticamente en tu navegador para no volver a escribirlos en futuros planos).
- **Escalas Oficiales ANATI**: selección automática o manual entre las escalas permitidas (`100, 200, 250, 300, 400, 500, 600, 700, 800, 900, 1000` y múltiplos).
- **Notas Técnicas**: Hoja IGN (autodetectada), Equipo, Monumentación, **Plano de Referencia N°** y **Fecha de Aprobación** al final de las notas.
- **Localización Regional y Detalle de Amarre**:
  - **Localización Regional**: `1:25,000` (lotes) o `1:40,000` (fincas grandes), con rosa de los vientos, cuadrícula UTM exterior (`3⁴²`, `9³³`) y el lote resaltado.
  - **Detalle de Amarre**: `1:10,000` o `1:15,000`, con vértices principales numerados (`1, 2, 3...`), recuadro `LOTE MEDIDO` y **2 intersecciones de calles cercanas** (puedes detectarlas automáticamente con **`🔍 Auto-detectar 2 Calles Cercanas`** o marcarlas con precisión en el mapa usando **`📍 Elegir en mapa`**). El algoritmo evita automáticamente traslapes entre cajas y flechas.

### Pestaña 3: `Capas y Papel`
- Elige **Modo Plano ANATI (620×470 mm)** o **Modo Simple (Model Space)**, tamaño de papel del PDF (`ANATI 620×470`, `ARCH D 36"×24"`, `Tabloide 17"×11"`) y qué capas incluir.

### Formatos de Descarga
- **`Descargar PDF (Plano ANATI)`**: genera el plano vectorial listo para imprimir o revisar, mostrando accesos directos **`👁️ Ver / Imprimir PDF`** y **`⬇ Guardar PDF`**.
- **`Descargar DXF + Imágenes (.ZIP)`**: genera un paquete estándar tipo *eTransmit* de AutoCAD:
  1. `<Nombre>_ANATI.dxf` (**AutoCAD AC1015 / R2000+**) con Model Space 1:1 en metros UTM y Paper Space (`Layout1`) idéntico al PDF, con capas organizadas, grosores reales (`lineweights`), `SELLO / REVISION` de `10×10 cm` exactos y entidades `IMAGE`/`IMAGEDEF` vinculadas.
  2. `<Nombre>_Regional.jpg` y `<Nombre>_Amarre.jpg` (mapas IGN recortados y anotados).
  3. `LEEME_AUTOCAD.txt`.
  > **Cómo abrirlo en AutoCAD / Civil 3D**: descomprime **todos los archivos del `.ZIP` en la misma carpeta** y abre el `.DXF`. Al entrar a la pestaña **`Layout1`**, ambas imágenes aparecerán colocadas y escaladas automáticamente.

---

## 7. Colindantes, Calles y Servidumbres Viales

Dentro del modal **`Plano DXF / PDF`**, abre la pestaña **`🛣️ Colindantes y Calles`**:

- Para cada lindero de la poligonal puedes elegir:
  - **🛣️ Calle / Servidumbre Vial**: define **Nombre de la Vía**, **Ancho de Servidumbre (m)**, **Ancho de Rodadura (m)** y **Material** (`Asfalto`, `Concreto`, `Tierra`, `Tosca`, `Adoquín`). Se dibuja a escala real hacia el exterior del lote tanto en PDF como en DXF.
  - **🏡 Finca Colindante**: ingresa **Folio Real**, **Código de Ubicación** y **Propiedad de**; el sistema rotula los textos paralelos al lindero con marcas divisorias exteriores.
  - **📝 Otro**: para ríos, quebradas, servidumbres pluviales o resto libre.

---

## 8. Guardar Planos y Compartir por Enlace Interactivo

### 💾 Mis Planos (Biblioteca Local + Respaldo `.topo.json`)
- Guarda todos los proyectos que desees localmente en tu navegador (`localStorage`) con su fecha, cantidad de puntos y área ANATI.
- Desde cada plano guardado puedes **📂 Abrir**, copiar su **🔗 Link** en un clic o **✕ Eliminar**.
- Usa **`⬇ Respaldo .JSON`** y **`⬆ Cargar .JSON`** para guardar copias de seguridad en tu PC o pasar proyectos completos a otro equipo.

### 🔗 Compartir Link (Interactivo y Sin Servidor)
- Pulsa **`Compartir Link`** en la cinta superior para generar un enlace comprimido (`https://calculos.ricardosanjur.com/#p=z....`).
- Incluye opciones para decidir si deseas compartir también los datos ANATI/Colindantes y las hojas IGN activas.
- Cualquier cliente, colega o revisor que abra ese link verá el polígono **dinámicamente en el mapa**, podrá cambiar entre Satelital/Híbrido/Topo/IGN, consultar medidas y descargar el PDF o DXF.
- Incluye botón directo **`💬 Enviar por WhatsApp`**.

---

## 9. Suite de Calculadoras Geodésicas y GNSS

Cambia a la pestaña **`Calculadoras`** en la barra superior para acceder a las **7 herramientas especializadas** (con mini-mapa interactivo sincronizado y botón `📍 Mapa` para llevar cualquier punto a COGO):

1. **UTM ↔ Geográficas (Lat/Lon)**: conversión bidireccional WGS84 (Zonas 17N/18N o cualquiera 1–60) con salida en Grados Decimales (DD) y `G° M' S"`.
2. **Geocéntricas ECEF (`X, Y, Z`) ↔ UTM (`E, N, h`)**: ideal para procesar vectores GNSS / SIRGAS.
3. **Transformación de Datum `NAD27 ↔ WGS84`**: transformación 3D Molodensky/Bursa-Wolf con parámetros oficiales NIMA/DMA para **Panamá / Centroamérica (`EPSG:1171`: 0, +125, +194)**, **Zona del Canal (`EPSG:1170`: 0, +125, +201)**, CONUS o parámetros personalizados.
4. **Grados Decimales (`DD`) ↔ Sexagesimales (`G° M' S"`)**.
5. **Calendario GPS / GNSS**: calcula **Día del Año (DOY)**, **Semana GPS**, **Día de Semana**, **Segundos de Semana (SOW)**, **Día Juliano (JD/MJD)** y nombres de archivos **RINEX / SP3**, con calendario mensual interactivo.
6. **Ajuste Helmert 2D (Local → Oficial UTM)**: reproyecta levantamientos completos de Estación Total por Mínimos Cuadrados (4 parámetros conforme o 3 parámetros rígida), con reporte de residuales, RMSE, exportación CSV y carga directa al mapa COGO.
7. **Factor de Escala Combinado (CSF)**: calcula Factor de Escala de Cuadrícula (`k`), Factor de Elevación (`FE`) y **CSF** (`k × FE`) usando altura elipsoidal o cota ortométrica + ondulación geoidal, con **conversor por lotes** `UTM ↔ Terreno` (para replanteo con Estación Total).

---

## 10. Preguntas Frecuentes (FAQ) y Solución de Problemas

- **¿Mis datos o planos se guardan en algún servidor externo?**
  No. Todo funciona 100% en tu navegador. Los planos guardados en *Mis Planos* viven en tu `localStorage`, las hojas IGN subidas en tu `IndexedDB` y los enlaces compartibles viajan comprimidos dentro de la propia URL (`#p=...`).
- **¿Por qué al abrir el `.DXF` en AutoCAD no aparecen las imágenes de Localización Regional y Detalle de Amarre?**
  Debes **descomprimir todo el archivo `.ZIP` en una misma carpeta** antes de abrir el `.DXF` (no abras el `.DXF` directamente desde adentro de la vista previa del ZIP). Las imágenes están vinculadas por ruta relativa (`.\Nombre_Regional.jpg` y `.\Nombre_Amarre.jpg`).
- **¿Por qué no puedo activar el mapa Satelital o las hojas IGN?**
  Verifica en la barra superior que no estés en **`Sistema Local (Plano CAD)`**. Cambia a **`UTM WGS84 · Zona 17N`** (o `18N`).
- **¿Qué hago si mi finca está fuera de Chiriquí?**
  En **`🗺️ Hojas IGN`**, sección *2. Subir Nueva Hoja IGN*, puedes subir el PDF oficial del IGN Tommy Guardia (o JPG/PNG) de cualquier zona de Panamá ingresando sus 4 esquinas geográficas (`Sur`, `Norte`, `Oeste`, `Este`).
- **¿Cómo marco manualmente las 2 intersecciones de calles para el Detalle de Amarre?**
  Primero activa tu hoja IGN con **`🎯 Auto IGN`**. Luego abre **`Plano DXF / PDF`**, baja a *Localización Regional y Detalle de Amarre* y pulsa **`📍 Elegir en mapa`** en Intersección 1 e Intersección 2 para hacer clic exacto sobre los cruces de calles.
- **No veo los cambios nuevos después de una actualización**
  Presiona **`Ctrl + F5`** (Windows) o **`Cmd + Shift + R`** (Mac) para recargar sin caché.
