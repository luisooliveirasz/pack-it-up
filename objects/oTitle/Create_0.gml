yDistance = -200;
moving = true;

JuiceScaleCreate();

acId = acTitle;
acChannel = animcurve_get_channel(acId, "y");
acValue = 0;
acTime = 1.4;

timer = 60;

angle = global.titleAnim ? 15 : 0;

bonusAngle = 0;
bonusSineValue = 0;
bonusSineVelocity = 0;

// Depois da entrada, o título gira e escala em torno do centro (antes, em torno da base)
pivotAtCenter = false;