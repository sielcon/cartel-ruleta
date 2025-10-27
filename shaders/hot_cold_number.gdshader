shader_type canvas_item;

uniform float speed;
uniform float aperture;
uniform float power;
uniform float y_offset;

uniform sampler2D noise_texture;
uniform sampler2D color_texture;

void fragment() {
	vec4 pixel = texture(TEXTURE, UV);
	if (pixel.a > 0.0) {
		float noise = texture(noise_texture, vec2(UV.x, UV.y + TIME * speed)).r;
		float offseted_noise = UV.y * ((UV.y + aperture) * noise - aperture) - y_offset;
		vec3 color = pow(texture(color_texture, vec2(offseted_noise)).rgb, vec3(power));
	    COLOR = vec4(color, pixel.a);
	} else {
		COLOR = vec4(0.0);
	}
}