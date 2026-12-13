#version 330

#moj_import <minecraft:fog.glsl>
#moj_import <minecraft:dynamictransforms.glsl>
#moj_import <minecraft:globals.glsl>

#moj_import <minecraft:end_portal.glsl>

uniform sampler2D Sampler0;

in float sphericalVertexDistance;
in float cylindricalVertexDistance;
in vec4 vertexColor;
in vec4 origColor;
in vec2 texCoord0;
in vec2 texCoord1;

out vec4 fragColor;

// ============================================================
// 合併說明：本檔案同時保留了 White 包與 Pink 包
// 對 rendertype_item_entity_translucent_cull 各自的客製效果。
// 兩包各自使用不同的 alpha 標記值來標示特殊像素，彼此數值
// 不重疊，因此可以安全合併、不互相干擾：
//   alpha 249（僅限下方指定的 11 種顏色）→ White 包：不吃光影
//   alpha 253（任何顏色）                  → Pink 包：不吃光影
//   RGBA(0,0,1,252)                        → Pink 包：終界傳送門特效
// ============================================================

// --- White 包：指定顏色 + alpha 249 → 不吃光影 ---
const float WHITE_NO_SHADE_ALPHA = 249.0 / 255.0;
const float WHITE_NO_SHADE_TOLERANCE = 2.0 / 255.0;

const int WHITE_NO_SHADE_COUNT = 11;
const vec3 WHITE_NO_SHADE_COLORS[WHITE_NO_SHADE_COUNT] = vec3[WHITE_NO_SHADE_COUNT](
    vec3(151.0, 241.0, 250.0) / 255.0, // #97f1fa  sovereign_blade
    vec3( 24.0,  58.0, 136.0) / 255.0, // #183a88  stella
    vec3( 38.0,  85.0, 149.0) / 255.0, // #265595
    vec3( 53.0, 115.0, 164.0) / 255.0, // #3573a4
    vec3( 77.0, 155.0, 187.0) / 255.0, // #4d9bbb
    vec3( 97.0, 184.0, 202.0) / 255.0, // #61b8ca
    vec3(205.0, 213.0, 203.0) / 255.0, // #cdd5cb
    vec3(208.0, 218.0, 205.0) / 255.0, // #d0dacd
    vec3(211.0, 225.0, 209.0) / 255.0, // #d3e1d1
    vec3(217.0, 233.0, 214.0) / 255.0, // #d9e9d6
    vec3(221.0, 240.0, 217.0) / 255.0  // #ddf0d9
);

bool matchWhiteNoShade(vec4 c) {
    if (abs(c.a - WHITE_NO_SHADE_ALPHA) >= 0.005) {
        return false;
    }
    for (int i = 0; i < WHITE_NO_SHADE_COUNT; i++) {
        if (all(lessThan(abs(c.rgb - WHITE_NO_SHADE_COLORS[i]), vec3(WHITE_NO_SHADE_TOLERANCE)))) {
            return true;
        }
    }
    return false;
}

void main() {
    vec4 rawColor = texture(Sampler0, texCoord0);
    ivec4 iColor = ivec4(round(rawColor * 255.0));

    vec4 color;

    if (iColor.a == 253) {
        // Pink 包：任意顏色 + alpha 253 → 不吃光影
        color = vec4(rawColor.rgb, 1.0) * origColor * ColorModulator;
    } else if (iColor == ivec4(0, 0, 1, 252)) {
        // Pink 包：終界傳送門特效標記
        color = vec4(end_portal_effect(ScreenSize, GameTime), 1.0);
    } else if (matchWhiteNoShade(rawColor)) {
        // White 包：指定顏色 + alpha 249 → 不吃光影
        color = rawColor * origColor;
    } else {
        // 一般像素：套用正常光影
        color = rawColor * vertexColor * ColorModulator;
    }

    if (color.a < 0.1) {
        discard;
    }

    fragColor = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);
}
