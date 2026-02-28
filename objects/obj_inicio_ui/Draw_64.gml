/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


/// obj_inicio_ui - Draw GUI

var gw = display_get_gui_width();
var gh = display_get_gui_height();

var cx = gw * 0.5;


// Título
draw_set_color(c_black);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_set_font(fnt_titulo);

draw_text_transformed(cx, 40, title,2,2,0);

draw_set_font(-1);
draw_set_color(-1);

// Imagem logo abaixo do título
if (spr_img != noone)
{
    var sw = sprite_get_width(spr_img);
    var sh = sprite_get_height(spr_img);

    var sx = img_w / sw;
    var sy = img_h / sh;

    var img_x = cx - (img_w * 0.5) +150;
    var img_y = 310;

    draw_sprite_ext(spr_img, 0, img_x, img_y, sx, sy, 0, c_white, 1);
	
}


// reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);



