//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float uIntensity;

void main()
{
	vec4 fragment = texture2D(gm_BaseTexture, v_vTexcoord);
	vec3 color = fragment.rgb;
	
	if (fragment.a > 0.0 && fragment.rgb != vec3(0.0))
	{
		color = mix(fragment.rgb, vec3(1.0), uIntensity);
	}
    gl_FragColor = v_vColour * vec4(color, fragment.a);
}
