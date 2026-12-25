# 03 — Enrutar YouTube con Voicemeeter Standard + Virtual Cable

> **Hallazgo importante de pruebas reales:** en **Voicemeeter Standard** solo existe **1 entrada virtual (`Voicemeeter Input`)**, aunque Windows liste `Voicemeeter AUX Input` y `In 3`. Para escuchar el audio de YouTube **procesado por FL Studio sin eco ni acople**, la ruta verificada usa **`VB-Audio Virtual Cable`**.

## Configuración exacta verificada (Solo Laptop + Auriculares Bluetooth `P47`)

1. **Windows → Salida de sonido:**
   - **`CABLE Input (VB-Audio Virtual Cable)`** *(YouTube entra separado del retorno de FL Studio)*.
2. **Voicemeeter Standard → `HARDWARE OUT` (arriba a la derecha):**
   - **`A1`:** `MME: Speakers (Realtek(R) Audio)` — fija el reloj maestro en **`48kHz | 1024`**.
   - **`A2`:** `MME: Headphones (P47)` *(salida Bluetooth opcional/actual)*.
   - **Importante:** deja el botón **`M` (Mute)** de `MAIN OUT (A)` **apagado (gris)**; si se enciende, silencia `A1` y `A2` a la vez. Para silenciar solo los altavoces del laptop, baja `Speakers (Realtek)` a **`0`** en `mmsys.cpl → Reproducción → Propiedades → Niveles`.
3. **Voicemeeter Standard → `Stereo Input 1` (YouTube → FL Studio):**
   - Elige **`WDM: CABLE Output (VB-Audio Virtual Cable)`** *(en pruebas reales `MME` mostró el texto en rojo y truncado; **`WDM`** funcionó correctamente)*.
   - Activa **`►B` ON** (verde) y **`►A` OFF** (gris).
4. **Voicemeeter Standard → `VIRTUAL INPUT` (`Voicemeeter Input`, retorno de FL Studio):**
   - Activa **`►A` ON** (verde) y **`►B` OFF** (gris).

## Alternativa opcional: TV LG por HDMI

- Perfil legado conservado: [`config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml`](../../config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml).
- Consulta [`config/voicemeeter/README.md`](../../config/voicemeeter/README.md) para ver cómo alternar salidas.

## Problemas reales encontrados

Revisa la bitácora completa en **[08 — Pruebas reales y complicaciones](../../docs/runbooks/08_Field_Tests.md)** (`Status: Disabled`, `CABLE Output` en rojo con `MME`, Bluetooth `44.1 kHz` arrastrando el reloj maestro, `M` de `MAIN OUT`, etc.).
