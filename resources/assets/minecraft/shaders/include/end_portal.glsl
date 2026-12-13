#version 330

#moj_import <minecraft:matrix.glsl>


const vec3[] COLORS = vec3[](
  vec3(0.022087, 0.098399, 0.110818),
  vec3(0.011892, 0.095924, 0.089485),
  vec3(0.027636, 0.101689, 0.100326),
  vec3(0.046564, 0.109883, 0.114838),
  vec3(0.064901, 0.117696, 0.097189),
  vec3(0.063761, 0.086895, 0.123646),
  vec3(0.084817, 0.111994, 0.166380),
  vec3(0.097489, 0.154120, 0.091064),
  vec3(0.106152, 0.131144, 0.195191),
  vec3(0.097721, 0.110188, 0.187229),
  vec3(0.133516, 0.138278, 0.148582),
  vec3(0.070006, 0.243332, 0.235792),
  vec3(0.196766, 0.142899, 0.214696),
  vec3(0.047281, 0.315338, 0.321970),
  vec3(0.204675, 0.390010, 0.302066),
  vec3(0.080955, 0.314821, 0.661491)
);

const mat4 SCALE_TRANSLATE = mat4(
  0.5, 0.0, 0.0, 0.25,
  0.0, 0.5, 0.0, 0.25,
  0.0, 0.0, 1.0, 0.0,
  0.0, 0.0, 0.0, 1.0
);

float hash12(vec2 p) {
  vec3 p3 = fract(vec3(p.xyx) * 0.1031);
  p3 += dot(p3, p3.yzx + 33.33);
  return fract((p3.x + p3.y) + p3.z);
}

mat4 end_portal_layer(float layer, float gameTime) {
  mat4 translate = mat4(
    1.0, 0.0, 0.0, 17.0 / layer,
    0.0, 1.0, 0.0, (2.0 + layer / 1.5) * (gameTime * 1.5),
    0.0, 0.0, 1.0, 0.0,
    0.0, 0.0, 0.0, 1.0
  );
  mat2 rotate = mat2_rotate_z(radians((layer * layer * 4321.0 + layer * 9.0) * 2.0));
  mat2 scale = mat2((4.5 - layer / 4.0) * 2.0);

  return mat4(scale * rotate) * translate * SCALE_TRANSLATE;
}

vec3 end_portal_effect(vec2 screenSize, float gameTime) {
  vec3 color = vec3(0.463, 0.337, 0.467) * COLORS[5];
  //vec3 color = vec3(0.463, 0.337, 0.467) * COLORS[15];
  for(int i=0; i<16; ++i) {
    vec4 proj = vec4(gl_FragCoord.xy / screenSize, 0, 1) * end_portal_layer(float(i+1), gameTime);
    float pixel = hash12(floor(fract(proj.xy / proj.w) * 256.0));
    color.rgb += mix(step(0.95, pixel), step(0.99, pixel), 0.8) * COLORS[i];
  }
  return color;
}