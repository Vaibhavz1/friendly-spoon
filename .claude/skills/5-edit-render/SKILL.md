---
name: edit-render
description: Use when rendering the final video.
---

# edit-render

1. Render the HTML/JS scenes to MP4 with HyperFrames (vendor/hyperframes).
2. Mux voice + music with ffmpeg.
3. Normalise loudness: ffmpeg -i in.mp4 -af loudnorm=I=-14:TP=-1.5:LRA=11 out.mp4
4. Export to out/final.mp4 at 1080x1920.

## Make it yours
(Replace the steps above with your own version.)
