/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
draw_set_font(fnt_vitoria);

if (won)
{
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);


    draw_text(display_get_gui_width()/2, display_get_gui_height()/2, "SINAPSE CONCLUÍDA!");

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

draw_set_font(fnt_vitoria);
if (lost)
{
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text(display_get_gui_width()/2, display_get_gui_height()/2, "VOCÊ NÃO CONSEGUIU CONECTAR!!");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}



// HUD básica: ações únicas + HP com sprite (A e B)
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

var ax = 16;
var ay = 16;

draw_set_font(fnt_acoes);
draw_text(ax, ay, "Ações: " + string(actions_shared));

// tamanho do ícone na HUD
var icon_size = 96 +48;

function draw_hp_icon(_hp, _x, _y, _icon_size)
{
    if (spr_hp == noone) { draw_text(_x, _y, "-"); return; }

    var hp = clamp(_hp, 1, 3); // 1..3
    var frames = sprite_get_number(spr_hp);

    // Caso A: sprite tem 3 subimages (frames)
    if (frames >= 3)
    {
        var frame = hp - 1; // 0..2
        var sw = sprite_get_width(spr_hp);
        var sh = sprite_get_height(spr_hp);

        var sx = _icon_size / sw;
        var sy = _icon_size / sh;

        draw_sprite_ext(spr_hp, frame, _x, _y, sx*2, sy, 0, c_white, 1);
        return;
    }

   
}

// HP A
draw_set_font(fnt_dialogo);
draw_text(ax + 70 + 300, ay + 16 +icon_size+18-125, "MIELINA:");
if (instance_exists(playerA)) draw_hp_icon(playerA.hp, ax + 70 + 400, ay + 16 +icon_size+18-200, icon_size);
else draw_text(ax + 70, ay + 26, "-");

// HP B
draw_text(ax + 70+1000, ay + 16 +icon_size+18-125, "MIELINA:");
if (instance_exists(playerB)) draw_hp_icon(playerB.hp, ax + 70+1100, ay + 16 + icon_size + 18 - 200, icon_size);
else draw_text(ax + 70, ay + 26 + icon_size + 18, "-");

draw_set_font(-1);


if (show_tutorial)
{
    draw_set_font(fnt_acoes)
	var gw = display_get_gui_width();
    var gh = display_get_gui_height();

    var txt = "Use WASD ou as setas para se movimentar - CONECTE OS DOIS AO MESMO TEMPO";
	var txt2 = " O anti-Charcot realizará o movimento oposto ao Charcot";

    draw_set_alpha(0.75);
    draw_set_color(c_black);
    draw_rectangle(gw*0.5 - 260, gh - 120, gw*0.5 + 260, gh - 70, false);

    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(gw*0.5, gh - 145, txt);
	draw_text(gw*0.5, gh - 95, txt2);

    // reset
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
	draw_set_font(-1);
}



/*
// HUD básica: ações únicas + HP separado
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

var ax = 16;
var ay = 16;

draw_text(ax, ay, "Ações: " + string(actions_shared));

if (instance_exists(playerA)) {
    draw_text(ax, ay + 20, "HP A: " + string(playerA.hp));
} else {
    draw_text(ax, ay + 20, "HP A: -");
}

if (instance_exists(playerB)) {
    draw_text(ax, ay + 40, "HP B: " + string(playerB.hp));
} else {
    draw_text(ax, ay + 40, "HP B: -");
}
