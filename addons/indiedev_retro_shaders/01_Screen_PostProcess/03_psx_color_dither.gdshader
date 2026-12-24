// PSX Color Quantization + 4x4 Ordered Bayer Dithering (Godot 4.x)
shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;
uniform float color_levels : hint_range(2.0, 32.0) = 12.0;
uniform float dither_strength : hint_range(0.0, 1.0) = 0.65;

float bayer4x4(vec2 p) {
	int x = int(mod(p.x, 4.0));
	int y = int(mod(p.y, 4.0));
	int m[16] = int[16](0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5);
	return float(m[y * 4 + x]) / 16.0 - 0.5;
}

void fragment() {
	vec3 col = texture(screen_texture, SCREEN_UV).rgb;
	float b = bayer4x4(FRAGCOORD.xy) * dither_strength / color_levels;
	col = floor((col + b) * color_levels + 0.5) / color_levels;
	COLOR = vec4(clamp(col, 0.0, 1.0), 1.0);
}
