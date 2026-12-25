# Arquitectura — KP3 como Controlador MIDI + Canal YouTube

## Separación de rutas: Audio vs Control MIDI

La clave para usar el **KORG KAOSS PAD KP3** como controlador en un **solo laptop** sin interfaz de audio externa es separar claramente dos caminos:

```mermaid
flowchart LR
    subgraph Audio["Ruta de audio (48 kHz)"]
        YT["Windows / YouTube"] --> VAIO["Voicemeeter Input (VAIO)"]
        VAIO --> ASIO["Voicemeeter Virtual ASIO"]
        ASIO --> MIX["FL Studio 25.2 (Mixer)"]
        MIX --> OUT["Altavoces / Auriculares del Laptop"]
        OUT -.->|"Opcional (HDMI)"| TV["TV LG (Intel Display Audio)"]
    end

    subgraph Control["Ruta de control MIDI (USB)"]
        KP3["KORG KAOSS PAD KP3"] -->|"USB MIDI (XY Pad / botones / fader)"| MIDI["FL Studio MIDI Settings<br/>& Link to Controller"]
        MIDI --> MIX
    end
```

### 1. Ruta de audio (YouTube → FL Studio)
- El navegador (YouTube) envía su audio al dispositivo predeterminado de Windows: **Voicemeeter Input (VAIO)**.
- **Voicemeeter Virtual ASIO** transporta ese audio hacia una entrada del **Mixer de FL Studio**.
- FL Studio procesa y reproduce la salida hacia los altavoces/auriculares del laptop (**Realtek**).
- **Opción escalable:** si en algún momento conectas un monitor/TV **LG por HDMI**, puedes usar el perfil alternativo [`hdmi-lg-tv.v0.1.xml`](../../config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml) sin cambiar el resto del flujo.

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
