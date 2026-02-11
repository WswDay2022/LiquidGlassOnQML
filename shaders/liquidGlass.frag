#version 440 core
#extension GL_ARB_separate_shader_objects : enable
#extension GL_ARB_shading_language_420pack : enable

layout(location = 0) in vec2 v_texCoord;
layout(location = 0) out vec4 fragColor;
layout(binding = 1) uniform sampler2D u_in;

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    float u_noise;
    float u_glowWeight;
    float u_glowBias;
    float u_glowEdge0;
    float u_glowEdge1;
    float u_glowFocus;
    float u_glowAngle;
    float u_powFactor;
    float u_factor;
    int u_cornerRadius;
    int u_glowPattern;
    vec2 u_resolution;
    vec4 u_color;
    vec4 u_glowColor;
};

float sdRoundedBox(vec2 p, vec2 b, float r) {
    vec2 q = abs(p) - b + r;
    return min(max(q.x, q.y), 0.0) + length(max(q, 0.0)) - r;
}

float rand(vec2 co) {
    return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    vec2 uv = v_texCoord * 2.0 - 1.0;
    float minDim = max(min(u_resolution.x, u_resolution.y), 1.0);
    float radius = min(u_cornerRadius / minDim * 2.0, 1.0);
    float d = sdRoundedBox(uv, vec2(1.0), radius);
    if (d >= 0.0) discard;
    vec2 dir = normalize(uv);

    // 偏移
    vec2 offset = -dir * u_factor * pow(1.0 - abs(d), u_powFactor);
    vec4 noise = vec4(vec3(rand(gl_FragCoord.xy * 1e-3) - 0.5), 0.0);
    vec4 color = texture(u_in, v_texCoord + offset) + noise * u_noise;
    float dist = length(uv);
    vec2 dir2 = vec2(cos(u_glowAngle), sin(u_glowAngle));
    float directional = dot(dir, dir2) * 0.5 + 0.5;

    // 绘制高光
    float glow = u_glowPattern == 0 ?
        sin(dist * 10.0 + u_glowAngle) * 0.5 + 0.5
        : mix(1.0 - dist, directional, u_glowFocus);
    float glowIntensity = glow * u_glowWeight * smoothstep(u_glowEdge0, u_glowEdge1, abs(d));
    vec3 glowEffect = u_glowColor.rgb * glowIntensity * u_glowColor.a;
    vec3 finalColor = color.rgb * (1.0 + u_glowBias) * u_color.rgb + glowEffect;
    fragColor = vec4(finalColor, color.a * u_color.a * qt_Opacity);
}