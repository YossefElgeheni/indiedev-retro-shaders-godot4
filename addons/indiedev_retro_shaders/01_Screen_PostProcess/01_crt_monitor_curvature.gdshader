// CRT Monitor Curvature, Scanlines & Vignette (Godot 4.x Screen Shader)
// Apply to a full-screen ColorRect inside a high-index CanvasLayer.
shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;
uniform float curvature : hint_range(0.0, 0.25) = 0.08;
uniform float scanline_strength : hint_range(0.0, 1.0) = 0.35;
uniform float scanline_count : hint_range(100.0, 1080.0) = 360.0;
uniform float vignette_strength : hint_range(0.0, 1.0) = 0.45;
uniform float brightness : hint_range(0.5, 1.6) = 1.12;

vec2 curve_uv(vec2 uv) {
	vec2 p = uv * 2.0 - 1.0;
	p *= 1.0 + vec2(p.y * p.y, p.x * p.x) * curvature;
	return p * 0.5 + 0.5;
}

void fragment() {
	vec2 uv = curve_uv(SCREEN_UV);
	if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
		COLOR = vec4(0.0, 0.0, 0.0, 1.0);
	} else {
		vec3 col = texture(screen_texture, uv).rgb;
		float scan = sin(uv.y * scanline_count * 3.14159265) * 0.5 + 0.5;
		col *= mix(1.0, 0.65 + 0.35 * scan, scanline_strength);
		vec2 d = uv - 0.5;
		float vig = clamp(1.0 - dot(d, d) * 2.2 * vignette_strength, 0.0, 1.0);
		col *= vig * brightness;
		COLOR = vec4(col, 1.0);
	}
}
