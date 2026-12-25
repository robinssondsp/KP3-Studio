# Arquitectura — KP3 como Controlador MIDI + Canal YouTube

## Separación de rutas: Audio vs Control MIDI

La clave para usar el **KORG KAOSS PAD KP3** como controlador en un **solo laptop** sin interfaz de audio externa es separar claramente dos caminos:

```mermaid
flowchart LR
    subgraph Audio["Ruta de audio sin eco (48 kHz)"]
        YT["Windows / YouTube"] --> CI["CABLE Input<br/>(VB-Audio Virtual Cable)"]
        CI --> SI1["Voicemeeter Standard<br/>Stereo Input 1 (WDM, B ON / A OFF)"]
        SI1 --> ASIO["Voicemeeter Virtual ASIO<br/>Status: Open 48 kHz"]
        ASIO --> MIX["FL Studio 25.2<br/>Mixer: Youtube in -> Master"]
        MIX --> VI["Voicemeeter Standard<br/>VIRTUAL INPUT (A ON / B OFF)"]
        VI --> A1["A1: Realtek (MME, 48 kHz)<br/>Reloj maestro"]
        VI --> A2["A2: Headphones P47 (MME)<br/>Salida Bluetooth"]
        A1 -.->|"Opcional (HDMI)"| TV["TV LG (Intel Display Audio)"]
    end

    subgraph Control["Ruta de control MIDI (USB)"]
        KP3["KORG KP3 (EXT.CTRL)<br/>SHIFT + PROG 8"] -->|"CC #049-#056, #093-#095<br/>Notas C2-D#2 (+ XY Pad)"| MIDI["FL Studio MIDI Settings<br/>& Link to Controller"]
        MIDI --> MIX
    end
```

### 1. Ruta de audio sin eco (YouTube → Virtual Cable → Voicemeeter Standard → FL Studio)
- El navegador (YouTube) envía su audio a **`CABLE Input (VB-Audio Virtual Cable)`** (`48000 Hz`).
- **`Voicemeeter Standard`** recibe ese audio en **`Stereo Input 1`** usando **`WDM: CABLE Output (VB-Audio Virtual Cable)`** (`►B` ON, `►A` OFF). *(Se usa `WDM` porque en pruebas reales `MME` mostró el dispositivo en rojo; ver [`08_Field_Tests.md`](../runbooks/08_Field_Tests.md).)*
- **`Voicemeeter Virtual ASIO`** (`Status: Open at 48000Hz`) transporta la señal hacia el canal **`Youtube in`** del Mixer de FL Studio.
- El `Master` de FL Studio vuelve a **`VIRTUAL INPUT` (`Voicemeeter Input`)** (`►A` ON, `►B` OFF) y sale por **`A1` (`MME: Speakers Realtek`, reloj maestro `48 kHz`)** y **`A2` (`MME: Headphones P47` Bluetooth)**.
- **Opción escalable:** si en algún momento conectas un monitor/TV **LG por HDMI**, puedes usar el perfil alternativo [`hdmi-lg-tv.v0.1.xml`](../../config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml).

### 2. Ruta de control MIDI (KP3 → FL Studio)
- El **KP3** se conecta únicamente por **USB** al laptop (no requiere cables RCA/TRS para controlar FL Studio).
- Windows lo reconoce mediante el driver **KORG USB-MIDI**.
- **FL Studio** recibe los mensajes MIDI (CC/Note) del KP3 y los enlaza a perillas, filtros, volúmenes o plugins con **Link to controller**.

## Alcance explícito

- **Incluido:** guía paso a paso, checklist de 48 kHz, respaldo de referencia `.kpa`/`.flp`/`.xml`, plantilla de mapeo MIDI y scripts de verificación de integridad.
- **Fuera de alcance por ahora:** infraestructura de estudio de grabación, hardware externo adicional o Send/Return de audio analógico hacia el KP3.

## Evolución natural de la guía

| Etapa | Enfoque |
|---|---|
| **v2.0 (Base actual)** | Repositorio reenfocado, limpio y verificado: ruta YouTube → FL Studio + esqueleto de guía KP3 controlador. |
| **v2.x (Mapeo documentado)** | Tabla completa de mensajes CC reales del KP3, ejemplos de efectos/mixer enlazados y archivos en `hardware/kp3/midi-maps/`. |
| **v2.y (Perfiles)** | Perfil exportado `laptop-default.xml` junto al opcional `hdmi-lg-tv.v0.1.xml`. |
