enum MENU_ELEMENT_TYPE
{
	BUTTON,
	TOGGLE,
	SLIDER,
	LIST
}

function Menu() constructor
{
	x = 0;
	y = 0;
	
	global.__menuFont = -1;
	alpha = 1;
	
	elementsGapY = 0;
	pagesElementLabelX = -1;
	pagesElementInputX = -1;
	elementsButtonGapX = 0;
	
	global.__menuColors =
	{
		notSelectedElement: -1,
		selectedElement: -1,
		buttonClick: -1,
	};
	
	global.__menuInput =
	{
		left: false,
		up: false,
		right: false,
		down: false,
		action: false
	};
	
	pages = array_create(0);
	pageIndex = 0;
	layoutDirty = true;
	
	
	static Update = function()
	{
		with (global.__menuInput)
		{
			left = input_check_pressed("left");
			up = input_check_pressed("up");
			right = input_check_pressed("right");
			down = input_check_pressed("down");
			action = input_check_pressed("action");
			enter = input_check_pressed("enter");
		}
		if (layoutDirty)
		{
			Layout();
		}
		pages[pageIndex].Update();
	}
	
	static Draw = function()
	{
		if (layoutDirty)
		{
			Layout();
		}
		draw_set_font(global.__menuFont);
		pages[pageIndex].Draw(x, alpha);
		draw_set_font(-1);
	}
	
	static AddPage = function()
	{
		array_push(pages, new Page());
	}
	
	static InvalidateLayout = function()
	{
		layoutDirty = true;
	}
	
	// Calcula num só lugar a posição de cada elemento, a área clicável (bbox) dele e a posição
	// dos botões de seta. O Draw só desenha: o layout é refeito quando algo que o afeta muda
	// (posição, fonte, espaçamentos, elementos).
	static Layout = function()
	{
		if (!is_array(pagesElementLabelX) || !is_array(pagesElementInputX))
		{
			return;
		}
		
		draw_set_font(global.__menuFont);
		var rowHeight = string_height(" ");
		var arrowWidth = sprite_get_width(menu_icons_22x22_2);
		
		for (var p = 0; p < array_length(pages); ++p)
		{
			var labelX = x - pagesElementLabelX[p];
			var inputX = x + pagesElementInputX[p];
			var pageElements = pages[p].elements;
			
			for (var i = 0; i < array_length(pageElements); ++i)
			{
				var element = pageElements[i];
				var rowY = y + (elementsGapY * element.index);
				
				element.labelX = labelX;
				element.inputX = inputX;
				element.rowY = rowY;
				element.rowHeight = rowHeight;
				
				if (element.type == MENU_ELEMENT_TYPE.BUTTON)
				{
					var labelWidth = string_width(element.label);
					element.bbox = {left: x - (labelWidth * 0.5), top: rowY, right: x + (labelWidth * 0.5), bottom: rowY + rowHeight};
				}
				else
				{
					var inputHalfWidth = element.maxInputWidth * 0.5;
					element.bbox = {left: labelX, top: rowY, right: inputX + inputHalfWidth + elementsButtonGapX + (arrowWidth * 0.5), bottom: rowY + rowHeight};
					element.buttons[0].SetPosition(inputX - inputHalfWidth - elementsButtonGapX, rowY + (rowHeight * 0.5));
					element.buttons[1].SetPosition(inputX + inputHalfWidth + elementsButtonGapX, rowY + (rowHeight * 0.5));
				}
			}
		}
		
		draw_set_font(-1);
		layoutDirty = false;
	}
	
	static PageExists = function(_pageIndex)
	{
		return array_length(pages) - 1 >= _pageIndex;
	}
	
	static Page = function() constructor
	{
		elements = array_create(0);
		elementsNumber = 0;
		elementSelected = -1;
		elementIndex = -1;
		// Verdadeiro quando a seleção atual veio do mouse (e não do teclado)
		selectedByMouse = false;
	
		static Update = function()
		{
			var inputYDelta = global.__menuInput.down - global.__menuInput.up;
			if (inputYDelta != 0)
			{
				elementIndex += inputYDelta;
				selectedByMouse = false;
				if (elementIndex < 0)
				{
					elementIndex = elementsNumber - 1;
				}
				else if (elementIndex > elementsNumber - 1)
				{
					elementIndex = 0;
				}
				audio_play_sound(sfx_ui_hover, 0, false);

				if (elements[elementIndex].type == MENU_ELEMENT_TYPE.BUTTON)
				{
					elements[elementIndex].SetScale(0.9, 1.2);
				}
				else
				{
					elements[elementIndex].SetScale(0.95, 1.1);
				}
			}
			
			CheckMouseMovement();
			
			array_foreach(elements, function(_value)
			{
				_value.Update();
			});
			
			if (elementIndex != -1)
			{
				elements[elementIndex].OnFocus();
			}
		}
		
		static CheckMouseMovement = function(_checkMovement = true, _clearIfNone = false)
		{
			if (_checkMovement && !input_mouse_moved())
			{
				return;
			}
			
			if (elementSelected == -1)
			{
				var i = 0;
				var noButtonSelected = true;
				repeat (array_length(elements))
				{
					var itemBbox = elements[i].bbox;
					if (device_mouse_x_to_gui(0) >= itemBbox.left && device_mouse_y_to_gui(0) >= itemBbox.top && device_mouse_x_to_gui(0) <= itemBbox.right && device_mouse_y_to_gui(0) <= itemBbox.bottom)
					{
						audio_play_sound(sfx_ui_hover, 0, false);
						elementSelected = elements[i];
						selectedByMouse = true;
						elementIndex = elementSelected.index;
						if (elements[elementIndex].type == MENU_ELEMENT_TYPE.BUTTON)
						{
							elements[elementIndex].SetScale(0.9, 1.2);
						}
						else
						{
							elements[elementIndex].SetScale(0.95, 1.1);
						}
						noButtonSelected = false;
					}
					++i;
				}
				if (noButtonSelected && (selectedByMouse || _clearIfNone))
				{
					// Só desmarca se a seleção veio do mouse (ou ao trocar de página):
					// mexer o mouse fora dos itens não apaga a seleção feita pelo teclado
					elementSelected = -1;
					elementIndex = -1;
					selectedByMouse = false;
				}
			}
			else
			{
				elementIndex = elementSelected.index;
				var itemBbox = elementSelected.bbox;
				if (!(device_mouse_x_to_gui(0) >= itemBbox.left && device_mouse_y_to_gui(0) >= itemBbox.top && device_mouse_x_to_gui(0) <= itemBbox.right && device_mouse_y_to_gui(0) <= itemBbox.bottom))
				{
					elementSelected = -1;
				}
			}
		}
		
		static Draw = function(_x, _alpha)
		{
			var i = 0;
			var worldMatrix = matrix_get(matrix_world);
			repeat (array_length(elements))
			{
				var value = elements[i];
				var _elementIndex = elementIndex;
				with (value)
				{
					var elementSelected = _elementIndex == i;
					with (global.__menuColors)
					{
						var elementColor = !elementSelected ? notSelectedElement : selectedElement;
					}
					
					// Matrix transformation
					var matrixX = _x;
					var matrixY = rowY + (rowHeight * 0.5);
					var elementMatrix = matrix_multiply(worldMatrix, matrix_build(-matrixX, -matrixY, 0, 0, 0, 0, 1, 1, 1));
					elementMatrix = matrix_multiply(elementMatrix, matrix_build(matrixX, matrixY, 0, 0, 0, 0, xScale, yScale, 1));
					matrix_set(matrix_world, elementMatrix);
					
					if (type != MENU_ELEMENT_TYPE.BUTTON)
					{
						var input = GetInput();
						
						draw_set_color(elementColor);
						other.DrawTextOutline(labelX, rowY, label, elementColor, _alpha);
						draw_set_color(c_white);
						
						matrixX = inputX;
						var oldMatrix = elementMatrix;
						elementMatrix = matrix_multiply(elementMatrix, matrix_build(-matrixX, -matrixY, 0, 0, 0, 0, 1, 1, 1));
						elementMatrix = matrix_multiply(elementMatrix, matrix_build(matrixX, matrixY, 0, 0, 0, 0, inputScale.xScale, inputScale.yScale, 1));
						matrix_set(matrix_world, elementMatrix);
						
						draw_set_halign(fa_center);
						other.DrawTextOutline(inputX, rowY, input, elementColor, _alpha);
						draw_set_halign(fa_left);
						
						matrix_set(matrix_world, oldMatrix);
						
						draw_set_color(c_white);
						
						var j = 0;
						repeat (array_length(buttons))
						{
							buttons[j].Draw(_alpha);
							++j;
						}
					}
					else
					{
						draw_set_halign(fa_center);
						other.DrawTextOutline(_x, rowY, label, elementColor, _alpha);
						draw_set_halign(fa_left);
						
						if (elementSelected)
						{
							draw_sprite(menu_icons_22x22, 0, _x - (string_width(label) * 0.5) - 10, rowY + (string_height(label) * 0.5));
						}
					}
					
					// Reset matrix	
					matrix_set(matrix_world, worldMatrix);
				}
				++i;
			}
		}
		
		static DrawTextOutline = function(_x, _y, _text, _color, _alpha)
		{
			static directions =
			[
				[-1,  0],
				[ 0, -1],
				[ 1,  0],
				[ 0,  1],
				[-1,  1],
				[ 1, -1],
				[ 1,  1],
				[-1, -1],
			];
			draw_set_alpha(_alpha);
			draw_set_color(c_black);
			for (var j = 0; j < 8; j++)
			{
				draw_text(_x + directions[j][0] * 2, _y + directions[j][1] * 2, _text);
			}
			draw_text(_x, _y + 3, _text);
			draw_set_color(_color);
			draw_text(_x, _y, _text);
			draw_set_color(c_white);
			draw_set_alpha(1);
		}

		static AddElement = function(_newElement)
		{
			_newElement.index = array_length(elements);
			array_push(elements, _newElement);
			++elementsNumber;
			return _newElement;
		}
		
		static Element = function(_label, _type, _callback, _value, _list) constructor
		{
			label = _label;
			type = _type;
			Callback = _callback;
			value = _value;
			// Opcional: função que lê o valor atual de um estado que pode mudar fora do menu
			ReadValue = undefined;
			// Som tocado ao ativar o elemento (botões)
			confirmSound = sfx_ui_confirm;
			// Preenchidos por Menu.Layout
			labelX = 0;
			inputX = 0;
			rowY = 0;
			rowHeight = 0;
			bbox = {left: 0, top: 0, right: 0, bottom: 0};

			if (_type == MENU_ELEMENT_TYPE.LIST)
			{
				list = _list;
			}
			
			maxInputWidth = 0;
			if (_type != MENU_ELEMENT_TYPE.BUTTON)
			{
				buttons = array_create_ext(2, function(_index)
				{
					return new Button(0, 0, _index);
				});
				buttonCallbacks = [-1, -1];
				maxInputWidth = function()
				{
					var width;
					draw_set_font(global.__menuFont);
					switch (type)
					{
						case MENU_ELEMENT_TYPE.TOGGLE:
						{
							width = string_width("Off");
						}
						break;
					
						case MENU_ELEMENT_TYPE.SLIDER:
						{
							width = string_width("10");
						}
						break;
					
						case MENU_ELEMENT_TYPE.LIST:
						{
							var longestListElement = function()
							{
								var listElement = list[0];
								for (var i = 1; i < array_length(list); i++)
								{
									if (string_length(list[i]) > string_length(listElement))
									{
										listElement = list[i];
									}
								}
								return listElement;
							}();
							width = string_width(longestListElement);
						}
						break;
					}
					draw_set_font(-1);
					return width;
				}();
			}
			
			JuiceScaleCreate();
			
			inputScale = {};
			with (inputScale)
			{
				JuiceScaleCreate();
			}
			
			static Update = function()
			{
				if (!is_undefined(ReadValue))
				{
					value = ReadValue();
				}
				JuiceScaleUpdate();
				with (inputScale)
				{
					JuiceScaleUpdate();
				}
				if (type != MENU_ELEMENT_TYPE.BUTTON)
				{
					array_foreach(buttons, function(_value)
					{
						_value.Update();
					});
				}
			}
			
			static OnFocus = function()
			{
				if (type != MENU_ELEMENT_TYPE.BUTTON)
				{
					if (global.__menuInput.left)
					{
						ExecuteButtonCallback(0);
						audio_play_sound(sfx_ui_confirm, 0, false);
					}
					if (global.__menuInput.right)
					{
						ExecuteButtonCallback(1);
						audio_play_sound(sfx_ui_confirm, 0, false);
					}

					array_foreach(buttons, function(_value, _index)
					{
						_value.selected = true;
						var buttonClicked = _value.OnFocus();
						if (buttonClicked)
						{
							ExecuteButtonCallback(_index);
							audio_play_sound(sfx_ui_confirm, 0, false);
						}
					});
				}
				else
				{
					if (global.__menuInput.enter)
					{
						Activate();
					}
					if (global.__menuInput.action)
					{
						if (device_mouse_x_to_gui(0) >= bbox.left && device_mouse_y_to_gui(0) >= bbox.top && device_mouse_x_to_gui(0) <= bbox.right && device_mouse_y_to_gui(0) <= bbox.bottom)
						{
							Activate();
						}
					}
				}
			}

			// Ativação de um botão (Enter ou clique): toca o som do elemento e chama o callback
			static Activate = function()
			{
				audio_play_sound(confirmSound, 0, false);
				Callback();
			}

			static ExecuteButtonCallback = function(_index)
			{
				buttonCallbacks[_index]();
							
				var callbackArgument = value;
				Callback(callbackArgument);
							
				inputScale.SetScale(1.1);
			}
			
			static GetInput = function()
			{
				switch (type)
				{
					case MENU_ELEMENT_TYPE.TOGGLE:
					{
						return value ? "On" : "Off";
					}
					break;
					
					case MENU_ELEMENT_TYPE.SLIDER:
					{
						return string(round(value * 10));
					}
					break;
					
					case MENU_ELEMENT_TYPE.LIST:
					{
						return list[value];
					}
					break;
				}
			}
			
			static Button = function(_x, _y, _imageIndex) constructor
			{
				x = _x;
				y = _y;
				imageIndex = _imageIndex;
				CalculateBbox();
				JuiceScaleCreate();
				clickColorIntensity = 0;
				alpha = 0;
				selected = false;
				
				static Update = function()
				{
					if (selected)
					{
						alpha = min(1, alpha + 0.125);
					}
					else
					{
						alpha = max(0, alpha - 0.25);
					}
					selected = false;
					
					clickColorIntensity = max(0, clickColorIntensity - 0.05);	
					JuiceScaleUpdate();
				}
				
				static OnFocus = function()
				{
					if (point_in_rectangle(device_mouse_x_to_gui(0), device_mouse_y_to_gui(0), bbox.left, bbox.top, bbox.right, bbox.bottom))
					{
						if (global.__menuInput.action)
						{
							SetScale(1.2);
							
							clickColorIntensity = 1;
							return true;
						}
					}
					return false;
				}
				
				static CalculateBbox = function()
				{
					var xOffset = sprite_get_xoffset(menu_icons_22x22_2);
					var yOffset = sprite_get_yoffset(menu_icons_22x22_2);
					var width = sprite_get_width(menu_icons_22x22_2);
					var height = sprite_get_height(menu_icons_22x22_2);
					bbox =
					{
						left: x - xOffset,
						top: y - yOffset,
						right: x + (width - xOffset),
						bottom: y + (height - yOffset)
					}
				}
				
				static SetPosition = function(_x, _y)
				{
					x = _x;
					y = _y;
					
					CalculateBbox();
				}
				
				static Draw = function(_alpha)
				{
					draw_sprite_ext(menu_icons_22x22_2, imageIndex, x - (xScale == 1 ? 1 : 0), y, xScale, yScale, 0, clickColorIntensity <= 0 ? c_white : merge_color(c_white, global.__menuColors.buttonClick, clickColorIntensity), _alpha * alpha);
				}
			}
		}
	}
}

function CreateMenu()
{
	return new Menu();
}

function MenuSetPosition(_menu, _x, _y)
{
	with (_menu)
	{
		x = _x;
		y = _y;
		layoutDirty = true;
	}
}

function MenuSetFont(_menu, _font)
{
	with (_menu)
	{
		global.__menuFont = _font;
		layoutDirty = true;
	}
}

function MenuSetAlpha(_menu, _alpha)
{
	with (_menu)
	{
		alpha = _alpha;
	}
}

function MenuSetColors(_menu, _notSelectedElement, _selectedElement, _buttonClick)
{
	with (_menu)
	{
		global.__menuColors.notSelectedElement = _notSelectedElement;
		global.__menuColors.selectedElement = _selectedElement;
		global.__menuColors.buttonClick = _buttonClick;
	}
}

function MenuSetElementsGapY(_menu, _elementsGapY)
{
	with (_menu)
	{
		elementsGapY = _elementsGapY;
		layoutDirty = true;
	}
}

function MenuSetPagesElementLabelX(_menu, _pageElementLabelX)
{
	with (_menu)
	{
		pagesElementLabelX = _pageElementLabelX;
		layoutDirty = true;
	}
}

function MenuSetPagesElementInputX(_menu, _pagesElementInputX)
{
	with (_menu)
	{
		pagesElementInputX = _pagesElementInputX;
		layoutDirty = true;
	}
}

function MenuSetElementsButtonGapX(_menu, _elementsButtonGapX)
{
	with (_menu)
	{
		elementsButtonGapX = _elementsButtonGapX;
		layoutDirty = true;
	}
}

function MenuAddElement(_menu, _pageIndex, _label, _type, _callback, _value = undefined, _list = undefined)
{
	with (_menu)
	{
		if (!PageExists(_pageIndex))
		{
			AddPage();
		}
		with (pages[_pageIndex])
		{
			var element = AddElement(new Element(_label, _type, _callback, _value, _list));
			var button1Callback, button2Callback;
			with (element)
			{
				switch (_type)
				{
					case MENU_ELEMENT_TYPE.TOGGLE:
					{
						button1Callback = function()
						{
							value = !value;
						};
						button2Callback = button1Callback;
					}
					break;
					
					case MENU_ELEMENT_TYPE.SLIDER:
					{
						button1Callback = function()
						{
							value = max(0, value - 0.1);
						};
						button2Callback = function()
						{
							value = min(1, value + 0.1);
						};
					}
					break;
					
					case MENU_ELEMENT_TYPE.LIST:
					{
						button1Callback = function()
						{
							--value;
							if (value < 0)
							{
								value = array_length(list) - 1;
							}
						};
						button2Callback = function()
						{
							++value;
							if (value > array_length(list) - 1)
							{
								value = 0;
							}
						};
					}
					break;
				}
			}
			
			if (element.type != MENU_ELEMENT_TYPE.BUTTON)
			{
				element.buttonCallbacks[0] = button1Callback;
				element.buttonCallbacks[1] = button2Callback;
			}
		}
		layoutDirty = true;
	}
	return element;
}

function MenuElementSetValueReader(_element, _readValue)
{
	_element.ReadValue = _readValue;
}

// Som tocado ao ativar um botão (padrão: sfx_ui_confirm)
function MenuElementSetSound(_element, _sound)
{
	_element.confirmSound = _sound;
}

/// Adiciona as páginas de opções, iguais no menu principal e no menu de pausa:
/// página 1 (Audio, Fullscreen, Back) e página 2 (volumes, Back).
/// O botão "Options" da página 0 deve chamar MenuChangePage(menu, 1).
function MenuAddOptionsPages(_menu)
{
	// Callbacks não enxergam variáveis locais: o menu vai como o self deles
	var context = { menu: _menu };

	MenuAddElement(_menu, 1, "Audio", MENU_ELEMENT_TYPE.BUTTON, method(context, function()
	{
		MenuChangePage(menu, 2);
	}));
	if (!IS_ON_WEB)
	{
		var fullscreenToggle = MenuAddElement(_menu, 1, "Fullscreen", MENU_ELEMENT_TYPE.TOGGLE, function(_value)
		{
			GameSetFullscreen(_value)
		}, window_get_fullscreen());
		MenuElementSetValueReader(fullscreenToggle, function()
		{
			return window_get_fullscreen();
		});
	}
	var backFromOptions = MenuAddElement(_menu, 1, "Back", MENU_ELEMENT_TYPE.BUTTON, method(context, function()
	{
		MenuChangePage(menu, 0);
	}));
	MenuElementSetSound(backFromOptions, sfx_ui_back);

	MenuAddElement(_menu, 2, "Master", MENU_ELEMENT_TYPE.SLIDER, function(_value)
	{
		GameSetVolume("master", _value);
	}, GameGetVolume("master"));
	MenuAddElement(_menu, 2, "Music", MENU_ELEMENT_TYPE.SLIDER, function(_value)
	{
		GameSetVolume("music", _value);
	}, GameGetVolume("music"));
	MenuAddElement(_menu, 2, "SFX", MENU_ELEMENT_TYPE.SLIDER, function(_value)
	{
		GameSetVolume("sfx", _value);
	}, GameGetVolume("sfx"));
	var backFromAudio = MenuAddElement(_menu, 2, "Back", MENU_ELEMENT_TYPE.BUTTON, method(context, function()
	{
		MenuChangePage(menu, 1);
	}));
	MenuElementSetSound(backFromAudio, sfx_ui_back);
}

function MenuUpdate(_menu)
{
	_menu.Update();
}

// Avança as animações da página atual sem ler teclado, controle ou mouse
function MenuUpdateAnimations(_menu)
{
	with (_menu)
	{
		array_foreach(pages[pageIndex].elements, function(_value)
		{
			_value.Update();
		});
	}
}

function MenuDraw(_menu)
{
	_menu.Draw();
}

function MenuChangePage(_menu, _newPageIndex)
{
	with (_menu)
	{
		pageIndex = _newPageIndex;
		if (layoutDirty)
		{
			Layout();
		}

		with (pages[_newPageIndex])
		{
			elementSelected = -1;
			CheckMouseMovement(false, true);
			if (elementSelected != -1)
			{
				elementIndex = elementSelected.index;
			}
		}
	}
}