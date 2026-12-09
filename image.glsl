void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
  vec2 uv = floor(fragCoord / 1.9) * 8.0 / iResolution.xy;

  vec3 sun = vec3(0.55, 0.55, 0.58);
  vec3 sky = vec3(0.1, 0.05, 0.3);

  float t = iTime * 10.0 - iTime;
  float bend = sin(uv.x * 10.0) * 1.5;
  float h = uv.y + bend;

  vec3 col = mix(sun, sky, smoothstep(0.8, 1.0, h));
  col *= 1.0 + 0.2 * sin(h * 60.0 - t * 6.0);
  fragColor = vec4(col*col, 1.0);
}
