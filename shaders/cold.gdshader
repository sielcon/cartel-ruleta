shader_type canvas_item;
render_mode blend_add;

uniform float speed;

uniform sampler2D screen_texture;
uniform sampler2D noise_texture: repeat_enable;
uniform float power: hint_range(0.1, 10.0, 0.001) = 1;
uniform float min_threshold: hint_range(0.0, 1.0, 0.001) = 0.35;
uniform float max_threshold: hint_range(0.0, 1.0, 0.001) = 0.8;

// Control del fade
uniform float edge_min = 0.05; // donde empieza a aparecer
uniform float edge_max = 0.25; // donde queda 100%
uniform float edge_gain : hint_range(1.0, 50.0) = 15.0;


// Offsets Sobel (sin el centro)
const vec2 OFFSETS[8] = vec2[](
	vec2(-1.0, -1.0),
	vec2( 0.0, -1.0),
	vec2( 1.0, -1.0),
	vec2(-1.0,  0.0),
	vec2( 1.0,  0.0),
	vec2(-1.0,  1.0),
	vec2( 0.0,  1.0),
	vec2( 1.0,  1.0)
);

// Kernels Sobel
const float SOBEL_X[8] = float[](
	-1.0,  0.0,  1.0,
	-2.0,        2.0,
	-1.0,  0.0,  1.0
);

const float SOBEL_Y[8] = float[](
	-1.0, -2.0, -1.0,
	 0.0,        0.0,
	 1.0,  2.0,  1.0
);

void fragment() {
	vec4 color = texture(screen_texture, UV);
	float noise = texture(noise_texture, vec2(UV.x, UV.y + TIME * speed)).r;
	color.a *= smoothstep(min_threshold, max_threshold, pow(noise, power));
	COLOR = color;
}