# Youtuwu-downloader

Script para descargar contenido compatible con `yt-dlp` usando un enlace. Al ejecutarlo, puedes elegir exclusivamente entre:

- **MP4** para descargar video.
- **MP3** para extraer y convertir el audio.

## Uso

Ejecuta `YoutubeDownloader.bat`, pega el enlace y selecciona `1` para MP4 o `2` para MP3. Una opcion distinta se rechaza.

El script instala `yt-dlp` con `winget` si no esta disponible. Se requiere FFmpeg para convertir a MP3 y para combinar pistas de video y audio cuando sea necesario.
