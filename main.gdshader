shader_type canvas_item;

uniform vec4 outline_color : source_color = vec4(0.0, 1.0, 0.0, 1.0);
uniform float outline_size = 50.0;
uniform bool enabled = false;


void fragment() {
    vec4 color = texture(TEXTURE, UV);

    if (!enabled) {
        COLOR = color;
    }

    if (color.a == 0.0) {
        float a = 0.0;

        a += texture(TEXTURE, UV + vec2(TEXTURE_PIXEL_SIZE.x * outline_size, 0.0)).a;
        a += texture(TEXTURE, UV - vec2(TEXTURE_PIXEL_SIZE.x * outline_size, 0.0)).a;
        a += texture(TEXTURE, UV + vec2(0.0, TEXTURE_PIXEL_SIZE.y * outline_size)).a;
        a += texture(TEXTURE, UV - vec2(0.0, TEXTURE_PIXEL_SIZE.y * outline_size)).a;

        if (a > 0.0)
            COLOR = outline_color;
        else
            COLOR = color;
    } else {
        COLOR = color;
    }
	
	if (!enabled) {
        COLOR = color;
    }
}
