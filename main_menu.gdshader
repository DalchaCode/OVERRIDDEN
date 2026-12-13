shader_type canvas_item;

uniform float distortion_strength = 0.012;
uniform float movement_speed = 0.015;
uniform float noise_scale = 3.0;


float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	
	f = f * f * (3.0 - 2.0 * f);
	float a = hash(i);
	float b = hash(i + vec2(1.0, 0.0));
	float c = hash(i + vec2(0.0, 1.0));
	float d = hash(i + vec2(1.0, 1.0));
	return mix(mix(a, b, f.x),mix(c, d, f.x),f.y);}

void fragment() {
	vec2 uv = UV;
	float t = TIME * movement_speed;
	float nx = noise(uv * noise_scale + vec2(t, t * 0.4));
	
	float ny = noise(uv * noise_scale + vec2(17.0, 31.0) + vec2(-t * 0.3, t));
	vec2 distortion = vec2(nx, ny) - 0.5;
	uv += distortion * distortion_strength;
	
	COLOR = texture(TEXTURE, uv) * COLOR;
}
