shader_type canvas_item;

uniform float speed;
uniform float displacement;

uniform sampler2D screen_texture;
uniform sampler2D noise_texture: repeat_enable;

void fragment() {
	float noise_h = texture(noise_texture, vec2(UV.x + TIME * speed, UV.y + TIME * speed)).r - TEXTURE_PIXEL_SIZE.x * 0.5;
	float noise_v = texture(noise_texture, vec2(UV.x - TIME * speed, UV.y + TIME * speed)).r - TEXTURE_PIXEL_SIZE.y * 0.5;
	vec4 color = texture(screen_texture, UV + vec2(noise_h, noise_v) * displacement);
	COLOR = color;
}