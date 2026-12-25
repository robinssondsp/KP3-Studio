# Arquitectura de Audio — KP3-Studio v2

## Flujo principal (Solo Laptop + KP3 MIDI)

```mermaid
flowchart LR
    WIN["Windows / YouTube"] --> VAIO["Voicemeeter Input (VAIO)<br/>48 kHz"]
    VAIO --> ASIO["Voicemeeter Virtual ASIO"]
    ASIO --> FL["FL Studio 25.2<br/>Mixer & Routing"]
    FL --> OUT["Altavoces / Auriculares<br/>del Laptop (Realtek)"]

    KP3["KORG KAOSS PAD KP3<br/>(USB MIDI)"] <-->|"MIDI CC / XY Pad / Sync"| FL

    OUT -.->|"Perfil opcional (HDMI)"| TV["TV LG<br/>(Intel Display Audio)"]
```

## Decisiones de diseño

1. **Laptop-first:** el entorno base no depende de monitores externos ni cables adicionales; todo el flujo funciona de forma autónoma con YouTube, FL Studio y el KP3 vía USB MIDI.
2. **Escalabilidad a TV LG:** la salida externa queda aislada como perfil alternativo en [`config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml`](../../config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml), sin afectar la operación portátil.
3. **Frecuencia única de 48 kHz:** estándar transversal entre Windows, Voicemeeter y FL Studio.
4. **Diagramas como código:** reemplazar PNGs de arquitectura por Mermaid evita inflar el repositorio y permite diff textual en cada PR.

## Evolución prevista

| Etapa | Alcance |
|---|---|
| **v2.0 (Base actual)** | Repo limpio, laptop-first (YouTube → Voicemeeter → FL Studio), backup KP3 verificado, scripts de integridad y CI. |
| **v2.x (MIDI KP3)** | Mapeo real de XY Pad, FX Program y botones en `hardware/kp3/midi-maps/` + actualización de la plantilla `.flp`. |
| **v3.0 (Send/Return audio)** | Procesamiento de audio externo por hardware con KORG KP3 y grabación dentro de FL Studio. |
| **v4.0 (Automatización total)** | Exportación/restauración desatendida y opción multi-salida (laptop / TV LG / interfaz externa). |
