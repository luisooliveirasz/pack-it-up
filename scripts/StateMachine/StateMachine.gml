function StateMachine(_statesNumber, _defaultState) constructor
{
	state = -1;
	lastState = state;
	defaultState = _defaultState;
	
	locked = false;
	
	states[_statesNumber - 1] = 0;
	
	static Update = function()
	{
		if (!locked)
		{
			if (state == -1)
			{
				SetState(defaultState);
			}
			
			//Run the state update script and check for transition
			var func = states[state][1];
			with (other)
			{
				var stateTransition = func();
			}
			if (stateTransition != undefined)
			{
				SetState(stateTransition);
			}
		}
	}
	
	static AddState = function(_stateIndex, _updateScript, _beginScript = undefined, _endScript = undefined)
	{
		states[_stateIndex] = [_beginScript, _updateScript, _endScript]
	}
	
	static SetState = function(newState)
	{
		lastState = state;
		state = newState;
		
		if (lastState != state)
		{
			//Run the state begin script
			if (states[state][0] != undefined)
			{
				var func = states[state][0];
				with (other)
				{
					func();
				}
			}
			
			if (lastState != -1)
			{
				//Run the state end script (if is not undefined)
				if (states[lastState][2] != undefined)
				{
					var func = states[lastState][2];
					with (other)
					{
						func();
					}
				}
			}
		}
	}
}

function AnimationStateMachine() constructor
{
	sprite = -1;
	spriteRandomStack = array_create(0);
	useSpriteRandomStack = false;
	
	spriteName = "";
	lastSprite = -1;
	transitionEndSprite = -1;
	transition2EndSprite = -1;
	transition3EndSprite = -1;
	
	imageIndex = 0;
	imageSpeed = 0;
	imageNumber = 0;
	
	broadcastMessages = {};
	broadcastMessagePlayed = false;
	
	spritesCallback = {};
	
	stopAnimationWhenFinished = false;
	
	static Update = function()
	{
		imageIndex += imageSpeed;
		if (imageIndex >= imageNumber)
		{
			imageIndex = 0;
			if (!useSpriteRandomStack)
			{
				if (transitionEndSprite != -1)
				{
					SetSprite(transitionEndSprite);
					transitionEndSprite = -1;
				}
				else if (transition2EndSprite != -1)
				{
					SetSprite(transition2EndSprite);
					transition2EndSprite = -1;
				}
				else if (transition3EndSprite != -1)
				{
					SetSprite(transition3EndSprite);
					transition3EndSprite = -1;
				}
			}
			else
			{
				SetSprite(spriteRandomStack[irandom(array_length(spriteRandomStack) - 1)], true);
			}
		}
		else
		{
			imageIndex = imageNumber - 1;
		}
	}
	
	static SetSprite = function(_sprite, _useSpriteRandomStack = false)
	{
		lastSprite = sprite;
		imageIndex = 0;
	}
}