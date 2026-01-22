shader_type canvas_item;
render_mode blend_add;

uniform float speed;

uniform sampler2D screen_texture;
uniform sampler2D noise_texture: repeat_enable;
uniform float power: hint_range(0.1, 10.0, 0.001) = 1;
uniform float min_threshold: hint_range(0.0, 1.0, 0.001) = 0.35;
uniform float max_threshold: hint_range(0.0, 1.0, 0.001) = 0.8;
uniform float radial_filter_max: hint_range(0.0, 1.0, 0.01) = 0.5;
uniform float radial_filter_min: hint_range(0.0, 1.0, 0.01) = 0.5;
uniform float radial_radius: hint_range(0.0, 10.0, 0.1) = 1.0;

void fragment() {
	vec4 color = texture(screen_texture, UV);
	float noise = texture(noise_texture, vec2(UV.x, UV.y + TIME * speed)).r;
	// apply noise
	color.a *= smoothstep(min_threshold, max_threshold, pow(noise, power));
	// apply radial fade
	color.a *= smoothstep(radial_filter_min, radial_filter_max, radial_radius - length(UV * 2.0 - 1.0));
	COLOR = color;
}