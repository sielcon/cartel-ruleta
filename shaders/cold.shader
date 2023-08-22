shader_type canvas_item;

uniform float speed;

uniform sampler2D screen_texture;
uniform sampler2D noise_texture;

void fragment() {
	vec4 color = texture(screen_texture, UV);
	float noise = texture(noise_texture, vec2(UV.x, UV.y + TIME * speed)).r;
	color.a *= noise;
	COLOR = color;
}