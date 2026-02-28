/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


draw_self();

draw_set_color(c_black);
draw_set_font(fnt_titulo);
draw_set_halign(1);
draw_set_valign(1);
draw_text_transformed(x,y, "ENTREGAR A SUA MENSAGEM", .5, .5, 0);
draw_set_font(-1);

// reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(-1);





