uniform float u_gradient_height;

in vec4 v_color;
in float v_height_normalized;

void main() {
    vec4 color = v_color;
    if (u_gradient_height > 0.0 && v_height_normalized <= u_gradient_height) {
        float t = v_height_normalized / u_gradient_height;
        color = mix(vec4(0.271, 0.867, 1.0, 1.0), vec4(0.0, 0.173, 0.235, 1.0), t);
    }else{
        color = vec4(0.0, 0.173, 0.235, 1.0);
    }
    fragColor = color;

    #ifdef OVERDRAW_INSPECTOR
        fragColor = vec4(1.0);
    #endif
}
