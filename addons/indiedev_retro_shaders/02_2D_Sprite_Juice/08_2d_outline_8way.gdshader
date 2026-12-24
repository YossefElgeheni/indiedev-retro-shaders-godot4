// Crisp 8-Way 2D Sprite Outline (Godot 4.x)
// Tip: Ensure your sprite has 2-4px transparent padding around edges.
shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float outline_width : hint_range(0.0, 8.0) = 1.5;

void fragment() {
	vec4 tex = texture(TEXTURE, UV);
	if (tex.a > 0.1) {
		COLOR = tex;
	} else {
		vec2 s = TEXTURE_PIXEL_SIZE * outline_width;
		float a = 0.0;
		a += texture(TEXTURE, UV + vec2(s.x, 0.0)).a;
		a += texture(TEXTURE, UV + vec2(-s.x, 0.0)).a;
		a += texture(TEXTURE, UV + vec2(0.0, s.y)).a;
		a += texture(TEXTURE, UV + vec2(0.0, -s.y)).a;
		a += texture(TEXTURE, UV + vec2(s.x, s.y)).a;
		a += texture(TEXTURE, UV + vec2(-s.x, s.y)).a;
		a += texture(TEXTURE, UV + vec2(s.x, -s.y)).a;
		a += texture(TEXTURE, UV + vec2(-s.x, -s.y)).a;
		COLOR = a > 0.0 ? outline_color : vec4(0.0);
	}
}
