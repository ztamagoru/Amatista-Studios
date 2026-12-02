shader_type spatial;
render_mode blend_mix, cull_disabled, depth_draw_opaque, depth_prepass_alpha;

// --

uniform sampler2D texture_sick;
uniform sampler2D texture_healthy;

instance uniform float sickness;
const float max_sickness = 1.0;

// --

void fragment(){
	vec4 col_a = texture(texture_sick, UV);
	vec4 col_b = texture(texture_healthy, UV);

	vec3 final_color;
	float alpha;

	if ((sickness == 0.0) || (sickness >= max_sickness)) {
		final_color = sickness == 0.0 ? col_a.rgb : col_b.rgb;
		alpha = sickness == 0.0 ? col_a.a : col_b.a;
	} else {
		final_color = mix(col_a.rgb, col_b.rgb, sickness);
		alpha = mix(col_a.a, col_b.a, sickness);
	}

	ALBEDO = final_color;
	ALPHA = alpha;
}