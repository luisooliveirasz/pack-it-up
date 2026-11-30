var xx = round(x);
var yy = round(y);
var pointerH = sprite_get_height(balloon12);
DrawSetText(font, fa_center, fa_bottom);

var border = 4;
var textHeight = string_height(" ");

var yscale = (textCurrent != "" ? ((string_height(textCurrent) * scale) + border * 2) : ((string_height("A") + 4) * scale));
draw_sprite_ext(balloon21, 0, xx, yy - pointerH, (((string_width(textCurrent) + 18) * scale) / sprite_get_width(balloon21)), yscale / sprite_get_height(balloon21), 0, c_white, alpha);
draw_sprite_ext(balloon12, 0, xx, yy - 2 - pointerH, pointerScale, 1, 0, c_white, alpha);

draw_set_color(c_black);
draw_text_transformed(xx, yy + 1 - pointerH - border, textCurrent, scale, scale, 0);
draw_set_color(c_white);

DrawSetText(-1, -1, -1);