draw_set_font(fDialog);
var timer = oHUD.GetSpeedrunTimer();
draw_set_halign(fa_center);
draw_text_transformed(DISPLAY_WIDTH * 0.5, 3, timer, 0.5, 0.5, 0);
draw_set_halign(fa_left);
draw_set_font(-1);

var border = 32;
var paperWidth = sprite_get_width(sHUDPaper);
draw_sprite_ext(sHUDPaper, 0, border + paperWidth * 0.5, DISPLAY_HEIGHT - border - sprite_get_height(sHUDPaper) * 0.5, xScale, yScale, 0, c_white, 1);
draw_sprite_ext(image__2_, 0, border + paperWidth * 0.5, DISPLAY_HEIGHT - border - sprite_get_height(sHUDPaper) * 0.5 - 24 + (sprite_get_height(image__2_) * 0.5), head.xScale, head.yScale,0, c_white, 1);
DrawNumber(global.run.paperCount, border + paperWidth + 8, DISPLAY_HEIGHT - border);
DrawNumber(global.run.deaths, border + sprite_get_width(image__2_) + 3, DISPLAY_HEIGHT - border - 24);