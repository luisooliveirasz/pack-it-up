function Approach(_from, _to, _amount)
{
	return _from > _to ? max(_from - _amount, _to) : min(_from + _amount, _to);
}

function Isign(_value, _valueIfZero)
{
	var signedValue = sign(_value);
	if (signedValue == 0)
	{
		signedValue = _valueIfZero;
	}
	return signedValue;
}