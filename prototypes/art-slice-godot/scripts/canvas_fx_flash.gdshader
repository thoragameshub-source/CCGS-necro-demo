// PROTOTYPE - NOT FOR PRODUCTION
// Question: criatura por pecas + feel dao peso e legibilidade a 640x360?
// Date: 2026-12-06
// Purpose: flash branco de golpe + contorno de 1 px para separar o sprite do piso.
// Target: Godot 4.7, renderer Compatibility (web e desktop); 4 texture reads extras so com contorno, sem branches.
shader_type canvas_item;

group_uniforms hit_feedback;
uniform float flash_amount : hint_range(0.0, 1.0) = 0.0;
group_uniforms outline;
uniform float outline_amount : hint_range(0.0, 1.0) = 0.0;
uniform vec4 outline_color : source_color = vec4(0.03, 0.02, 0.05, 1.0);
group_uniforms;

void fragment() {
	vec2 px = TEXTURE_PIXEL_SIZE;
	// alfa maximo dos 4 vizinhos: so vira contorno onde o pixel e vazio
	float n = max(
		max(texture(TEXTURE, UV + vec2(px.x, 0.0)).a, texture(TEXTURE, UV - vec2(px.x, 0.0)).a),
		max(texture(TEXTURE, UV + vec2(0.0, px.y)).a, texture(TEXTURE, UV - vec2(0.0, px.y)).a));
	float empty = 1.0 - step(0.01, COLOR.a);
	COLOR = mix(COLOR, outline_color, empty * n * outline_amount);
	// flash: so o RGB muda, o alfa do sprite e preservado
	COLOR.rgb = mix(COLOR.rgb, vec3(1.0), flash_amount);
}
