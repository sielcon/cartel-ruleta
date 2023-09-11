shader_type canvas_item;

uniform float speed;

uniform sampler2D screen_texture;
uniform sampler2D noise_texture;
uniform float power: hint_range(0.1, 10.0, 0.001) = 1;
uniform float min_threshold: hint_range(0.0, 1.0, 0.001) = 0.35;
uniform float max_threshold: hint_range(0.0, 1.0, 0.001) = 0.8;

void fragment() {
	vec4 color = texture(screen_texture, UV);
	float noise = texture(noise_texture, vec2(UV.x, UV.y + TIME * speed)).r;
	color.a *= smoothstep(min_threshold, max_threshold, pow(noise, power));
	COLOR = color;
}