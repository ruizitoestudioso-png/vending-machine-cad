# Mini máquina expendedora: cotización y lista de compras (Cali)

Caja exterior **300 × 300 × 400 mm**, uniones a tope, **MDF de 5,5 mm** (espesor comercial) + **acrílico de 3 mm**.
Los DXF están en la carpeta [`DXF/`](DXF/), en milímetros, con dos capas:
**CORTE** (lo que corta el láser) y **NOTAS** (textos y marco, *no cortar*).

> **Cómo leer los precios.** Solo dos están confirmados en línea: el MDF de Homecenter y el servo de Falabella. El resto son **estimados de referencia**, porque no encontré precios publicados en pesos. Úsalos para tener una idea del presupuesto y confírmalos al cotizar.

---

## 1. Piezas a cortar

### MDF 5,5 mm: 15 piezas, **0,91 m²**, ~16,1 m de corte

| Archivo | Pieza | Cant. | Medida (mm) | Cortes internos |
|---|---|---|---|---|
| `MDF_Base.dxf` | Base | 1 | 300 × 300 | — |
| `MDF_Tapa.dxf` | Tapa | 1 | 300 × 300 | Ø16 manguera |
| `MDF_Lateral.dxf` | Laterales | 2 | 300 × 389 | — |
| `MDF_Trasera.dxf` | Trasera | 1 | 289 × 389 | Ø16 cable, 2 × Ø12 ejes A1/A2, 4 × Ø5 LEDs B1/B2/C1/C2 |
| `MDF_Frente.dxf` | Frente | 1 | 289 × 389 | ventana snacks 158×273, boca 132×67, LCD 72×25, teclado 24×5, monedas 2 × 30×4, nicho vaso 80×120 |
| `MDF_Divisor_Zonas.dxf` | Divisor de zonas | 1 | 289 × 389 | — |
| `MDF_Repisa.dxf` | Repisas | 3 | 170,5 × 138,5 | — |
| `MDF_Div_Columna_F1_F2.dxf` | Divisores de columna, filas 1 y 2 | 2 | 138,5 × 88,5 | — |
| `MDF_Div_Columna_F3.dxf` | Divisor de columna, fila 3 | 1 | 138,5 × 95 | — |
| `MDF_Techo_Nicho.dxf` | Techo del nicho | 1 | 113 × 289 | Ø12 boquilla |
| `MDF_Fondo_Nicho.dxf` | Fondo del nicho | 1 | 113 × 144,5 | — |

**`PLANCHA_MDF_5.5mm.dxf`**: las 15 piezas ya acomodadas en **un cuarto de lámina (1220 × 915 mm)**, con 6 mm entre piezas. Es el archivo que le mandas al taller.

### Acrílico 3 mm: 3 piezas, **0,08 m²**, ~2 m de corte

| Archivo | Pieza | Medida (mm) |
|---|---|---|
| `ACR_Acrilico_Ventana.dxf` | Ventana de snacks (va por dentro del frente) | 166 × 282 |
| `ACR_Acrilico_Rampa.dxf` | Rampa de caída (≈ 23°) | 170,5 × 160 |
| `ACR_Acrilico_Tapa_Abatible.dxf` | Tapa abatible de la boca | 138 × 73 |

**`PLANCHA_ACRILICO_3mm.dxf`**: las 3 piezas acomodadas en **400 × 373 mm**. Te alcanza con un pedazo de **40 × 40 cm**, y también caben en uno de 30 × 60 cm.

---

## 2. Cotización de la estructura

| Ítem | Cantidad | Precio | Fuente |
|---|---|---|---|
| MDF 5,5 mm Trupan 1,83 × 2,44 m (lámina entera) | 1 | **$76.900** | Homecenter, confirmado (varía por ciudad) |
| *o:* cuarto de lámina MDF 5,5 mm en un depósito | 1 | $25.000 – $35.000 | estimado |
| Acrílico transparente 3 mm, 40 × 40 cm | 1 | $20.000 – $40.000 | estimado |
| Corte láser (≈ 16 m en MDF + 2 m en acrílico, ~25–40 min) | 1 | $40.000 – $100.000 | estimado; cobran por minuto |
| Colbón madera 250 g | 1 | $8.000 – $12.000 | estimado |
| Tornillos para aglomerado 6 × 3/4" (para atornillar la trasera) | 1 caja | $6.000 – $10.000 | estimado |
| Escuadras metálicas 1" | 8 | $10.000 – $15.000 | estimado |
| Bisagras miniatura (tapa abatible) | 2 | $4.000 – $8.000 | estimado |
| Laca o sellador transparente en aerosol (zona del agua) | 1 | $18.000 – $30.000 | estimado |
| Lija 220 | 2 | $2.000 – $3.000 | estimado |
| Bandeja o rejilla plástica pequeña (escurridor, ~7 × 13 cm) | 1 | $3.000 – $8.000 | estimado |
| Manguera de silicona 6–8 mm | 1 m | $4.000 – $8.000 | estimado |
| **Subtotal estructura (con lámina entera de Homecenter)** | | **≈ $190.000 – $310.000** | |

Con lámina entera te sobran unas 3/4 partes del MDF. Sirven para pruebas de corte o para repetir una pieza si sale mal.

---

## 3. Electrónica (omite lo que ya tengas)

| Ítem | Cant. | Precio | Notas |
|---|---|---|---|
| Arduino Uno (clon) | 1 | $35.000 – $55.000 | estimado. Con LCD I2C, teclado, 2 servos, válvula, 4 LEDs y monedas usas ~18 pines: el Uno alcanza justo; un Mega da holgura. |
| Pantalla LCD 16x2 con módulo I2C | 1 | $15.000 – $25.000 | estimado |
| Teclado matricial 4x4 de membrana | 1 | $5.000 – $10.000 | estimado; el cable pasa por la ranura de 24 × 5 mm |
| Servo MG996R **de rotación continua (360°)** | 2 | ~$38.000 c/u | Falabella confirma $38.000 para el **MG996R estándar (180°)**; pide la versión 360° o motorreductor |
| Alambre galvanizado o acero 2–3 mm (para doblar las espirales A1/A2) | 2 m | $5.000 – $10.000 | estimado |
| Electroválvula solenoide 12 V 1/2" (agua, normalmente cerrada) | 1 | $20.000 – $35.000 | estimado |
| Módulo MOSFET o relé de 5 V + diodo 1N4007 para la válvula | 1 | $5.000 – $10.000 | estimado; el Arduino no puede mover la válvula directo |
| Fuente 12 V 5 A | 1 | $25.000 – $40.000 | estimado |
| Convertidor step-down LM2596 (12 V → 5–6 V para servos y Arduino) | 1 | $6.000 – $10.000 | estimado |
| LEDs 5 mm + resistencias 220 Ω | 4 | $2.000 – $3.000 | estimado |
| Cables dupont + protoboard o baquelita | 1 kit | $10.000 – $15.000 | estimado |
| **Monedas, opción barata:** 2 sensores infrarrojos (uno detrás de cada ranura) | 2 | $8.000 – $15.000 | estimado; cada ranura es de una sola moneda, así que el sensor dice cuál entró |
| **Monedas, opción completa:** monedero multimoneda CH-926 | 1 | $100.000 – $180.000 | estimado; reconoce la moneda de verdad, pero es lo más caro de la lista |
| **Subtotal electrónica (con sensores IR)** | | **≈ $210.000 – $305.000** | |
| **Subtotal electrónica (con CH-926)** | | **≈ $300.000 – $470.000** | |

Revisa cuál opción de monedas espera tu código: el CH-926 manda pulsos y los sensores IR solo dicen si algo pasó por la ranura.

---

## 4. Total aproximado

| Escenario | Total |
|---|---|
| Solo estructura (ya tienes la electrónica) | **≈ $190.000 – $310.000** |
| Estructura + electrónica con sensores IR | **≈ $400.000 – $615.000** |
| Estructura + electrónica con monedero CH-926 | **≈ $490.000 – $780.000** |

---

## 5. Dónde comprar en Cali

- **MDF:** Homecenter (cortes rectos en tienda) o un depósito de maderas. En Google Maps busca "depósito de maderas Cali" o "tableros MDF corte a medida Cali"; los depósitos venden cuartos de lámina.
- **Corte láser y acrílico:** primero pregunta en el laboratorio o taller de tu universidad. Si no hay, busca "corte láser Cali" en Google Maps y manda por WhatsApp `PLANCHA_MDF_5.5mm.dxf` y `PLANCHA_ACRILICO_3mm.dxf`. Muchos de esos talleres venden también el acrílico.
- **Ferretería:** cualquier ferretería de barrio.
- **Electrónica:** tiendas de electrónica y robótica de Cali o Mercado Libre Colombia (filtra por Valle del Cauca para que llegue rápido).

---

## 6. Qué decirle al taller láser

1. "Son DXF en **milímetros**. Cortar solo la capa **CORTE**; la capa **NOTAS** es texto, no se corta."
2. "MDF de **5,5 mm** y acrílico transparente de **3 mm**; a 3 mm, el acrílico deja el borde pulido."
3. "No compensen el kerf." El láser quita ~0,1–0,2 mm. En uniones a tope con colbón no importa.
4. Pide que te devuelvan los recortes del frente: sirven para pruebas.

---

## 7. Notas de armado

- **Orden sugerido:** base → laterales → trasera (atornillada, para poder abrirla y ver el Arduino) → divisor → repisas y divisores de columna → techo y fondo del nicho → acrílicos → frente → tapa.
- **Repisas:** las caras de abajo van a 106, 200 y 294 mm del piso. Dejan **150 mm libres al frente** para que caiga el producto.
- **Agua:** pinta con laca todo el nicho, el escurridor y el techo del nicho **antes de armar**. El MDF crudo se hincha con el agua.
- **Ojo:** el modelo de SolidWorks (`Caja_Expendedora.SLDPRT`) sigue con 6 mm de espesor; los DXF son los de **5,5 mm**. Las medidas exteriores (300 × 300 × 400) y las posiciones de agujeros y ventanas son las mismas.
