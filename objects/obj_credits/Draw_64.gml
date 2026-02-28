/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// obj_credits - Draw GUI

var w = display_get_gui_width();
var h = display_get_gui_height();

// fundo (opcional)
draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0, 0, w, h, false);

// fonte
if (fnt != -1) draw_set_font(fnt);

// desenha linhas centralizadas com fade nas bordas
draw_set_halign(fa_center);
draw_set_valign(fa_top);

for (var i = 0; i < array_length(credits); i++)
{
    var yy = y + top_padding + i * line_gap;

    // fade suave perto do topo/baixo
    var a = 1;
    if (yy < 40) a = clamp(yy / 40, 0, 1);
    if (yy > h - 60) a = clamp((h - yy) / 60, 0, 1);

    if (a <= 0) continue;

    draw_set_alpha(a);
    draw_set_color(c_white);
    draw_text(w * 0.5, yy, credits[i]);
}

draw_set_alpha(1);
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);




