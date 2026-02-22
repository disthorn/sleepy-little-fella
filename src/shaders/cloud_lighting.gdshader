shader_type canvas_item;
render_mode blend_mix;

uniform sampler2D noise_texture : repeat_enable;
uniform vec2 scroll_speed;
uniform float noise_scale = 0.1;

uniform vec2 camera_pos = vec2(0.0, 0.0);
uniform vec2 screen_size = vec2(640.0, 360.0);
uniform float distance = 0.0;
uniform float amount = 1.0;

void fragment() {
	vec2 world_uv = ((VERTEX + camera_pos) / screen_size * noise_scale) + vec2(distance, 0.0);
    world_uv += TIME * scroll_speed;

    vec4 base = texture(TEXTURE, UV);
    vec4 noise = texture(noise_texture, world_uv);

    float n = mix(1.0, noise.r, amount);
    COLOR = vec4(base.rgb * n, base.a);
}
