# 08 — Registro de Pruebas Reales y Complicaciones Encontradas

> Bitácora técnica obtenida durante la puesta en marcha real en Windows (**solo laptop + auriculares Bluetooth `P47` + YouTube + Voicemeeter Standard + VB-Audio Virtual Cable + FL Studio `25.2` + KORG KP3**).

---

## Resumen de la configuración funcional verificada

| Capa | Configuración confirmada | Estado |
|---|---|---|
| **Windows Salida** | `CABLE Input (VB-Audio Virtual Cable)` | ✅ Verificado |
| **Voicemeeter (edición)** | **Voicemeeter Standard** (1 entrada virtual `Voicemeeter Input`) | ✅ Verificado |
| **Voicemeeter `Stereo Input 1`** | **`WDM`**: `CABLE Output (VB-Audio Virtual Cable)` (`►B` ON, `►A` OFF) | ✅ Verificado (`API: Strip[0].Device.wdm`) |
| **Voicemeeter `VIRTUAL INPUT`** | `Voicemeeter Input` (`►A` ON, `►B` OFF) — retorno del `Master` de FL Studio | ✅ Verificado |
| **Voicemeeter `A1` (Reloj maestro)** | **`MME`**: `Speakers (Realtek(R) Audio)` → **`48kHz \| 1024`** | ✅ Verificado (`API: Bus[0].Device.mme`) |
| **Voicemeeter `A2` (Salida Bluetooth)** | **`MME`**: `Headphones (P47)` *(para no oír el laptop, bajar Realtek a `0` en `mmsys.cpl`)* | ✅ Verificado (`API: Bus[1].Device.mme`) |
| **FL Studio Audio Device** | `Voicemeeter Virtual ASIO` — **`Status: Open at 48000Hz, Float32LSB, 4x2 outputs, 4x2 inputs available`** | ✅ Verificado |
| **FL Studio Latencia reportada** | `input: 512smp, output: 1536smp, output + plugins: 1536smp (32ms)` | ✅ Verificado |
| **FL Studio Mixer** | Canal `Insert 1` (`VM-VAIO 1 - VM-VAIO 2`) con `Hardcore` / `Effector` recibiendo señal y enviando al `Master` | ✅ Verificado |
| **KP3 ↔ KP3 Editor** | `RECEIVE` / `TRANSMIT` sincronizados (`EXT.CTRL` / `Pattern 1`) | ✅ Verificado |
| **KP3 → FL Studio MIDI** | Reconocido como controlador MIDI en FL Studio | ✅ Verificado |

---

## Complicaciones reales documentadas (y cómo se resolvieron)

### 1. `Voicemeeter Virtual ASIO` muestra `Status: Disabled` (en rojo) en FL Studio
- **Síntoma:** en `Settings → Audio`, aunque `Voicemeeter Virtual ASIO` y `48000 Hz` están elegidos, aparece **`Status: Disabled`** en rojo y no carga el audio.
- **Causa:** Voicemeeter aún no tenía inicializado su reloj/salida `A1` o necesitaba reiniciar el motor / volver a abrir el driver ASIO desde FL Studio.
- **Solución:** asignar `A1` en Voicemeeter a `48 kHz`, ejecutar `Menu → Restart Audio Engine`, y volver a seleccionar `Voicemeeter Virtual ASIO` en FL Studio hasta ver **`Status: Open at 48000Hz`**.

### 2. Windows muestra `Voicemeeter AUX Input` y `In 3`, pero no existen en Voicemeeter Standard
- **Síntoma:** al cambiar la salida de Windows a `Voicemeeter AUX Input`, Voicemeeter deja de detectar YouTube.
- **Causa:** el paquete de drivers moderno de VB-Audio registra esos dispositivos en Windows aunque tengas abierto **Voicemeeter Standard**, que únicamente tiene **1** entrada virtual (`Voicemeeter Input`).
- **Solución:** en Voicemeeter Standard, separar las rutas usando **`VB-Audio Virtual Cable`** (`CABLE Input` en Windows → `CABLE Output` en `Stereo Input 1` de Voicemeeter) para evitar eco y feedback con el retorno de FL Studio.

### 3. Auriculares Bluetooth (`Headphones (P47)`) a `44.1 kHz` arrastran el reloj de Voicemeeter
- **Síntoma:** al colocar **`Headphones (P47)`** en **`A1`**, Voicemeeter cambió todo su reloj maestro de `48kHz` a **`44.1kHz | 1024`**, generando conflicto con `CABLE Output` y FL Studio (`48000 Hz`).
- **Solución:** usar **`A1`** = `MME: Speakers (Realtek(R) Audio)` (`48 kHz` como reloj maestro) y colocar los Bluetooth **`Headphones (P47)`** en **`A2`**.

### 4. `A1` vacío (`Internal Master CLOCK`)
- **Síntoma:** Voicemeeter muestra `48kHz | 512 Internal Master CLOCK` bajo `HARDWARE OUT` y no sale audio hacia ningún dispositivo.
- **Solución:** hacer clic en `A1` y confirmar que el nombre del dispositivo aparezca escrito ahí (no `Internal Master CLOCK`).

### 5. Botón `M` (Mute) en `MAIN OUT (A)` silencia `A1` y `A2` juntos
- **Síntoma:** todo está bien configurado pero no suena ni en altavoces ni en auriculares `P47`.
- **Causa:** en **Voicemeeter Standard**, los dos faders de salida son **`A` (`MAIN OUT`, agrupa `A1` + `A2`)** y **`B` (`VIRTUAL OUT`)** — **no** hay mute independiente solo para `A1`. Al activar el botón rojo `M` en `A`, se silencian ambos.
- **Solución:** dejar **`M` desactivado** (gris) en Voicemeeter. Para silenciar únicamente los altavoces del laptop manteniendo vivo el reloj `48 kHz`, abrir `Win + R` → `mmsys.cpl` → **Reproducción** → `Speakers (Realtek(R) Audio)` → **Propiedades → Niveles → `0`**.

### 6. `CABLE Output` en ROJO con `MME` (funciona al cambiar a `WDM`)
- **Síntoma:** `Stereo Input 1` muestra **`CABLE Output (VB-Audio Virtual`** en rojo con `MME`. En la barra de estado se observaba el nombre truncado típico de la API MME de 31 caracteres (`API: Strip[0].Device.mme = "CABLE Output (VB-Audio Virtual ";`).
- **Solución verificada:** cambiar **`Stereo Input 1`** a **`WDM: CABLE Output (VB-Audio Virtual Cable)`** (`API: Strip[0].Device.wdm = "CABLE Output (VB-Audio Virtual Cable)";`). Si sigue en rojo en otros equipos con Windows 11, revisar `Privacidad y seguridad → Micrófono → Permitir que las aplicaciones de escritorio accedan al micrófono`.

### 7. YouTube no cambia de salida inmediatamente
- **Síntoma:** tras cambiar el dispositivo de salida en Windows, el video sigue sin mandar señal.
- **Solución:** recargar la pestaña de YouTube (`F5`) para que el navegador abra el nuevo dispositivo.

### 8. Auriculares Bluetooth dejan de sonar tras apagarlos y reconectarlos (aunque las barras siguen moviéndose)
- **Síntoma:** todo el flujo funciona (`Stereo Input 1`, FL Studio `Insert 1`/`Master`, `MAIN OUT A` y `VIRTUAL OUT B` marcan señal en verde), pero tras apagar y volver a encender los auriculares Bluetooth (**`Headphones (P47)`**) ya no se escucha nada.
- **Causa:** al desconectarse y reconectarse el Bluetooth, Windows recrea el dispositivo de audio y **Voicemeeter conserva el enlace anterior** hasta reiniciar su motor.
- **Solución verificada:** en Voicemeeter ejecutar **`Menu → Restart Audio Engine`** (si no basta, volver a seleccionar `MME: Headphones (P47)` en `A2`).

### Nota práctica de ganancia (evitar distorsión)
- Mantener el fader de **`Stereo Input 1`** en **`0.0 dB`** (doble clic sobre el fader en Voicemeeter). En pruebas reales, subirlo a **`+6.6 dB`** llevó el `Master` de FL Studio al rojo (`-0.0 dB`) al pasar por plugins como `Hardcore` y `Effector`.

---

## Pruebas pendientes por registrar

- Capturar los valores exactos de **`Pad Assign`** (eje X / eje Y) y **`Pad Touch`** en `KP3 Editor` / `FL Studio Debugging log`.
- Guardar el perfil funcional de Voicemeeter Standard (`Menu → Save Settings...`) como `config/voicemeeter/profiles/laptop-cable-bt-p47.xml`.
- Documentar los parámetros/plugins exactos enlazados en FL Studio dentro del canal `Youtube in`.
