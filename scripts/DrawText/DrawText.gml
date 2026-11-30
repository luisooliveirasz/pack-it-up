function DrawNumber(_number, _x, _y)
{
	var numberString = string(_number);
	var i = 1;
	var numberX = _x;
	
	if (string_length(numberString) == 1)
	{
		numberString = string_insert("0", numberString, 1);
	}
	
	repeat (string_length(numberString))
	{
		var currentNumber = real(string_char_at(numberString, i));
		var width = currentNumber != 1 ? 11 : 9;
		draw_sprite(sHUDNumbers, currentNumber, numberX, _y);
		++i;
		numberX += width;
	}
}

function DrawSetText(_font, _hAlign, _vAlign)
{
	draw_set_font(_font);
	draw_set_halign(_hAlign);
	draw_set_valign(_vAlign);
}