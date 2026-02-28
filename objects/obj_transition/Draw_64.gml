/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// obj_transition - Draw GUI
if (!active) exit;

// overlay preto
draw_set_alpha(alpha);
draw_set_color(c_black);
draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);

// texto
if (label != "")
{
    // se quiser o texto acompanhando o fade, use alpha.
    // se quiser sempre 100%, use 1.
    draw_set_alpha(alpha);

    draw_set_color(label_color);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    if (label_font != -1) draw_set_font(label_font);

    var cx = display_get_gui_width() * 0.5;
    var cy = display_get_gui_height() * 0.5;

    draw_text(cx, cy, label);

    if (label_sub != "") {
        draw_text(cx, cy + 28, label_sub);
    }

    // reset alinhamento
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// reset geral
draw_set_alpha(1);
draw_set_color(c_white);


