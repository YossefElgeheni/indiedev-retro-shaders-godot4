# IndieDev Retro & 2D Juice Shaders for Godot 4 (Free CC0 Starter)

6 drop-in, zero-dependency **Godot 4.x `.gdshader`** files — **zero external noise textures required!**

## Included Shaders (CC0 1.0 Universal)
1. `01_crt_monitor_curvature.gdshader` — Screen-space CRT curve, scanlines & vignette (`canvas_item`)
2. `03_psx_color_dither.gdshader` — PSX color quantization + 4×4 Bayer dithering (`canvas_item`)
3. `08_2d_outline_8way.gdshader` — Crisp 8-way 2D sprite outline (`canvas_item`)
4. `09_hit_flash_damage.gdshader` — Instant hit-flash damage tween shader (`canvas_item`)
5. `10_procedural_burn_dissolve.gdshader` — Procedural fire-edge dissolve (`canvas_item`)
6. `21_psx_3d_vertex_snap_affine.gdshader` — Authentic PS1 3D vertex snap + affine UVs (`spatial`)

## Quick Setup
- **Screen shaders:** Add `CanvasLayer` → `ColorRect` (Full Rect) → assign `ShaderMaterial` → load `.gdshader`.
- **Sprite shaders:** Assign `ShaderMaterial` directly to `Sprite2D` / `AnimatedSprite2D` (use 2–4px padding for outlines).
- **3D shaders:** Assign to `MeshInstance3D` Material Override.

## Live Browser Playground & Full 25-Shader Pro Pack
- **Try the Interactive Live Shader Playground:** https://elgeheni.itch.io/godot4-retro-juice-shaders-free
- **Unlock ALL 25 Shaders (VHS glitch, Game Boy 4-color, Hologram, Water Ripple, Wind Sway, Shockwave, God Rays, Toon Cel & more):** https://elgeheni.itch.io/godot4-retro-juice-shaders-pro
- **Studio Mega Bundle (All 3 Packs — 200 SFX + 156 UI + 25 Shaders, Save 62%):** https://itch.io/s/247578/indiedev-studio-bundle-ui-kits-200-sfx-25-shaders

## License
CC0 1.0 Universal (Public Domain) — free for commercial & personal use, no attribution required.
