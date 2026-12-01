void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec2 uv = fragCoord.xy / iResolution.xy;
  vec4 scene = texture(iChannel0, uv);
  float background = 1.0 - smoothstep(0.025, 0.12, distance(scene.rgb, iBackgroundColor));

  float violet = exp(-dot((uv - vec2(0.12, 0.86)) * vec2(1.0, 0.8), (uv - vec2(0.12, 0.86)) * vec2(1.0, 0.8)) * 4.0);
  float cyan = exp(-dot((uv - vec2(0.92, 0.12)) * vec2(0.9, 1.0), (uv - vec2(0.92, 0.12)) * vec2(0.9, 1.0)) * 5.0);
  vec3 color = iBackgroundColor + vec3(0.10, 0.025, 0.18) * violet + vec3(0.015, 0.10, 0.14) * cyan;

  vec2 cell = fract(fragCoord.xy / 48.0);
  vec2 lineDistance = min(cell, 1.0 - cell);
  float grid = 1.0 - smoothstep(0.0, 0.018, min(lineDistance.x, lineDistance.y));
  vec2 majorCell = fract(fragCoord.xy / 192.0);
  vec2 majorDistance = min(majorCell, 1.0 - majorCell);
  float majorGrid = 1.0 - smoothstep(0.0, 0.012, min(majorDistance.x, majorDistance.y));
  color += vec3(0.025, 0.075, 0.10) * grid + vec3(0.04, 0.07, 0.11) * majorGrid;

  fragColor = vec4(mix(scene.rgb, color, background), scene.a);
}
