if (IsWorldPaused())
{
	exit;
}

if (delay <= 0)
{
	letters += spd;

	var _letter = floor(letters);
	textCurrent = string_copy(text, 1, _letter);
	

	if (_letter % 3 == 0 && letters < string_length(text))
	{
		if (play)
		{
			PlayRandomSound(sfx_boss_chat_01, sfx_boss_chat_02, sfx_boss_chat_03, sfx_boss_chat_04, sfx_boss_chat_05);
			//Play sound
			play = false;
		}
		else
		{
			play = true;
		}
	}
	
	var charAt = string_char_at(textCurrent, string_length(textCurrent));
	//charNextAt = string_char_at(text, string_length(textCurrent) < string_length(text) ? string_length(textCurrent) + 1 : string_length(textCurrent));
	if (charAt == "?")
	{
		delay =  delay1;
	}
	else if (charAt == ",")
	{
		delay = delay2;
	}
	else if (charAt == ".")
	{
		delay = delay3;
	}
}
else
{
	delay--;
}

draw_set_font(font);
if (h == 0)
{
	h = string_height(textCurrent) * scale;
}
w = string_width(textCurrent) * scale;
draw_set_font(-1);

if (control)
{
	if (input_check_pressed("jump"))
	{
		var leng = string_length(text);
		if ((letters >= leng))
		{
			control = false;
			alarm[0] = 1;
		}
		else
		{
			letters = leng;
		}
	}
}
pointerScale = lerp(pointerScale, 1, .15);
