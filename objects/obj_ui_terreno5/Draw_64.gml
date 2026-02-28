/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


/// obj_ui_terreno - Draw GUI

// acha controller da room atual (serve pra obj_controller e obj_controller2)
var ctl = noone;
if (instance_exists(obj_controller)) ctl = instance_find(obj_controller, 0);
if (instance_exists(obj_controller3)) ctl = instance_find(obj_controller3, 0);
if (instance_exists(obj_controller4)) ctl = instance_find(obj_controller4, 0);
if (instance_exists(obj_controller5)) ctl = instance_find(obj_controller5, 0);
if (instance_exists(obj_controller6)) ctl = instance_find(obj_controller6, 0);
else if (instance_exists(obj_controller2)) ctl = instance_find(obj_controller2, 0);
if (ctl == noone) exit;

var gw = display_get_gui_width();
var gh = display_get_gui_height();

// calcula box
var items = array_length(legend_tiles);
var rows = ceil(items / cols);
var box_h = rows * row_h + pad*2;

var x1 = margin;
var y1 = gh - margin - box_h + 15;
var x2 = gw - margin;
var y2 = gh - margin + 15;

// fundo
draw_set_alpha(bg_alpha);
draw_set_color(c_black);
//draw_rectangle(x1, y1, x2, y2, false);
draw_set_alpha(1);
draw_set_color(c_white);
//draw_rectangle(x1, y1, x2, y2, true);

// fonte 
draw_set_font(fnt_legendas);

// layout
var col_w = (x2 - x1) / cols;

for (var k = 0; k < items; k++)
{
    var col = k mod cols;
    var row = k div cols;

    var bx = x1 + pad + col * col_w;
    var by = y1 + pad + row * row_h;

    // pega o tile id no controller a partir do nome ("TILE_SPIKES" etc)
    var tile_name = legend_tiles[k];
    if (!variable_instance_exists(ctl, tile_name)) continue;

    var tile_id = variable_instance_get(ctl, tile_name);

    // pega sprite do tile (se existir)
    var spr = noone;
    if (variable_instance_exists(ctl, "tile_sprite"))
    {
        var ts = ctl.tile_sprite;
        if (is_array(ts) && tile_id >= 0 && tile_id < array_length(ts))
            spr = ts[tile_id];
    }

    // desenha ícone
    if (spr != noone)
    {
        var sx = icon / sprite_get_width(spr);
        var sy = icon / sprite_get_height(spr);
        draw_sprite_ext(spr, 0, bx, by + 4, sx, sy, 0, c_white, 1);
    }
    else
    {
        // fallback: quadradinho
        draw_set_color(c_gray);
        draw_rectangle(bx, by + 4, bx + icon, by + 4 + icon, false);
        draw_set_color(c_white);
        draw_rectangle(bx, by + 4, bx + icon, by + 4 + icon, true);
    }

    // texto
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);

    var txt = "";
    if (k < array_length(legend_text)) txt = legend_text[k];

    draw_text(bx + icon + 10, by + 8, txt);
}

draw_set_font(-1);

