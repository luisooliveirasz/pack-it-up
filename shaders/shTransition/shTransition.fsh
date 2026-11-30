#define PI 3.14159265359

varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 vPosition;

uniform float uProgress;
uniform bool uRoomChanged;

float rand(float co)
{
	vec2 vec = vec2(co);
	return fract(sin(dot(vec, vec2(12.9898,78.233))) * 43758.5453);
}

float circle(vec2 pos, float radius)
{
	float alpha = 0.0;
	vec2 delta = abs(vPosition - pos);
	float dist = sqrt((delta.x * delta.x) + (delta.y * delta.y));
	if (dist <= radius)
	{
		alpha = 1.0;
	}
	return alpha;
}

void main()
{
	vec2 resolution = vec2(480.0, 270.0);
	
	float diameter = 85.0;
	float maxRadius = diameter / 2.0;
	
	vec2 circlesGap = vec2(32.0, 30.0);
	
	vec2 loop = resolution / circlesGap;
	
	float alpha = float(uRoomChanged);
	float progress = !uRoomChanged ? uProgress : (1.0 - uProgress);
	
	for (float j = 0.0; j < 9999.0; j += 1.0)
	{
		if (j >= loop.x * (progress * 1.75))
		{
			break;
		}
		for (float i = 0.0; i < 9999.0; i += 1.0)
		{
			if (i > loop.y)
			{
				break;
			}
			
			float random1 = rand(j + i);
			float random2 = rand(j + i + 2.0);
			float radius1 = (maxRadius - (random2 * 16.0));
			float radius2 = radius1 * (progress * 1.75);
			
			if (!uRoomChanged)
			{
				alpha += circle(vec2(j * circlesGap.x, i * circlesGap.y + abs(random1 * 20.0)), radius2 - ((j / loop.x) * (radius1)));
			}
			else
			{
				alpha -= circle(vec2(j * circlesGap.x, i * circlesGap.y + abs(random1 * 20.0)), radius2 - ((j / loop.x) * (radius1)));
			}
		}
	}
	
    gl_FragColor = vec4(vec3(0.0), alpha);
}