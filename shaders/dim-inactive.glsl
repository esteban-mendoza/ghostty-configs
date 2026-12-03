// Port of the kitty dim-inactive-windows shader: unfocused panes get
// 55% brightness and 75% saturation.

const float INACTIVE_DIM = 0.55;
const float INACTIVE_SATURATION = 0.75;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec4 color = texture(iChannel0, fragCoord / iResolution.xy);
    if (iFocus > 0) {
        fragColor = color;
        return;
    }
    // Rec. 709 luminance
    float gray = dot(color.rgb, vec3(0.2126, 0.7152, 0.0722));
    vec3 rgb = mix(vec3(gray), color.rgb, INACTIVE_SATURATION) * INACTIVE_DIM;
    fragColor = vec4(rgb, color.a);
}
