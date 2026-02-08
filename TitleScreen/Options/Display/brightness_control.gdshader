shader_type canvas_item;
render_mode blend_premul_alpha;

uniform float brightness : hint_range(0.3, 1.5, 0.01) = 1.0;
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;

void fragment() {
	vec4 bg_color = texture(screen_texture, SCREEN_UV);

	COLOR = vec4(bg_color.rgb * brightness, bg_color.a);
}

