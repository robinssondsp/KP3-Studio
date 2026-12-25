# 03 — Enrutar el canal de YouTube con Voicemeeter

Voicemeeter hace de puente entre el navegador (**YouTube**) y el **Mixer de FL Studio** usando **Voicemeeter Virtual ASIO**.

## Configuración básica (Solo Laptop)

1. Abre **Voicemeeter**.
2. En **Hardware Out A1**, elige tus altavoces o auriculares del laptop (**Realtek**).
3. En la columna **Virtual Input (VAIO)**:
   - Activa **B1** si tu pista de FL Studio entra por el bus virtual, y **A1** si deseas monitorear directo. *(Evita activar ambos con monitoreo simultáneo en FL Studio para no escuchar doble señal.)*
4. Verifica en `Menu → System Settings / Options` que la frecuencia sea **48000 Hz**.

## Alternativa opcional: TV LG por HDMI

- Perfil conservado de la v1: [`config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml`](../../config/voicemeeter/profiles/hdmi-lg-tv.v0.1.xml).
- Revisa [`config/voicemeeter/README.md`](../../config/voicemeeter/README.md) para ver cómo alternar entre **Realtek (solo laptop)** y **LG TV (HDMI)**.

## Pendiente por guardar

Cuando tengas ajustados los niveles y botones exactos en tu laptop, exporta la configuración (`Menu → Save Settings...`) como:

- `config/voicemeeter/profiles/laptop-default.xml`
