function JuiceScaleCreate(_catchupSpeed = 0.2)
{
	xScale = 1.0;
	yScale = 1.0;
	xScaleValue = 1.0;
	yScaleValue = 1.0;
	scaleXSpeed = 0.0;
	scaleYSpeed = 0.0;
	catchupSpeed = _catchupSpeed;
	SetScale = function()
	{
		xScale = argument[0];
		yScale = argument_count > 1 ? argument[1] : argument[0];
	}
}

function JuiceScaleUpdate()
{
	scaleXSpeed = lerp(scaleXSpeed, xScaleValue - xScale, catchupSpeed);
	scaleYSpeed = lerp(scaleYSpeed, yScaleValue - yScale, catchupSpeed);

	xScale += scaleXSpeed;
	yScale += scaleYSpeed;
}