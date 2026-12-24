// Authentic PS1 / PSX 3D Vertex Snapping + Affine Texture Mapping (Godot 4.x Spatial)
shader_type spatial;
render_mode vertex_lighting, diffuse_lambert;

uniform sampler2D albedo_tex : source_color, filter_nearest;
uniform vec4 tint : source_color = vec4(1.0);
uniform float jitter_res : hint_range(40.0, 480.0) = 160.0;
uniform float affine_strength : hint_range(0.0, 1.0) = 1.0;

varying vec2 affine_uv;
varying float clip_w;

void vertex() {
	vec4 clip = PROJECTION_MATRIX * MODELVIEW_MATRIX * vec4(VERTEX, 1.0);
	clip.xy = floor(clip.xy / max(0.0001, clip.w) * jitter_res + 0.5) / jitter_res * clip.w;
	POSITION = clip;
	clip_w = max(0.0001, clip.w);
	affine_uv = mix(UV, UV * clip_w, affine_strength);
}

void fragment() {
	vec2 uv = mix(affine_uv, affine_uv / max(0.0001, clip_w), affine_strength);
	vec4 t = texture(albedo_tex, uv) * tint;
	ALBEDO = t.rgb;
}
