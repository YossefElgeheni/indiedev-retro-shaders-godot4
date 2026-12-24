// Procedural Burn Dissolve (Zero Noise Texture Required — Godot 4.x)
shader_type canvas_item;

uniform float dissolve_amount : hint_range(0.0, 1.0) = 0.0;
uniform float noise_scale : hint_range(2.0, 40.0) = 14.0;
uniform float edge_width : hint_range(0.01, 0.25) = 0.08;
uniform vec4 edge_color : source_color = vec4(1.0, 0.45, 0.08, 1.0);

float hash(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float vnoise(vec2 p) {
	vec2 i = floor(p); vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x),
			   mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	float n = vnoise(UV * noise_scale) * 0.7 + vnoise(UV * noise_scale * 2.3) * 0.3;
	if (n < dissolve_amount) discard;
	float edge = 1.0 - smoothstep(dissolve_amount, dissolve_amount + edge_width, n);
	vec3 col = mix(tex.rgb, edge_color.rgb * 1.4, edge);
	COLOR = vec4(col, tex.a);
}
