/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


/// obj_dialogue - Draw GUI

var gw = display_get_gui_width();
var gh = display_get_gui_height();

// fonte (opcional)
if (fnt != -1) draw_set_font(fnt);

// ===============================
// 1) ESCOLHAS / MENSAGEM (pós-diálogo final)
// ===============================
if (choice_mode || message_mode)
{
    // fundo escurecido
    draw_set_alpha(0.55);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);

    // ---------- Escolhas ----------
    if (choice_mode)
    {
        var cx = gw * 0.5;
        var cy = gh * 0.68;

        var x1a = cx - choice_gap*0.5 - choice_w;
        var y1a = cy - choice_h*0.5;
        var x2a = x1a + choice_w;
        var y2a = y1a + choice_h;

        var x1b = cx + choice_gap*0.5;
        var y1b = y1a;
        var x2b = x1b + choice_w;
        var y2b = y1b + choice_h;

        draw_set_alpha(0.85);
        draw_set_color(c_black);
        draw_rectangle(x1a, y1a, x2a, y2a, false);
        draw_rectangle(x1b, y1b, x2b, y2b, false);

        draw_set_alpha(1);
        draw_set_color(c_white);
        draw_rectangle(x1a, y1a, x2a, y2a, true);
        draw_rectangle(x1b, y1b, x2b, y2b, true);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        draw_text((x1a+x2a)*0.5, (y1a+y2a)*0.5, choice_label);
        draw_text((x1b+x2b)*0.5, (y1b+y2b)*0.5, choice_label);

        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }

    // ---------- Mensagem ----------
    if (message_mode)
    {
        var mw = gw * 0.70;
        var mh = 150;
        var mx1 = gw*0.5 - mw*0.5;
        var my1 = gh*0.5 - mh*0.5;
        var mx2 = mx1 + mw;
        var my2 = my1 + mh;

        draw_set_alpha(0.90);
        draw_set_color(c_black);
        draw_rectangle(mx1, my1, mx2, my2, false);

        draw_set_alpha(1);
        draw_set_color(c_white);
        draw_rectangle(mx1, my1, mx2, my2, true);

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_white);
        draw_text(gw*0.5, gh*0.5, msg_text);

        draw_set_alpha(0.8);
        draw_set_valign(fa_top);
        draw_text(gw*0.5, gh*0.5 + 50, "Clique / ENTER / ESPAÇO");

        draw_set_alpha(1);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }

    // reset
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);

    exit;
}

// ===============================
// 2) DIÁLOGO NORMAL
// ===============================
if (i >= array_length(lines)) exit;

var spk = lines[i].speaker;
var txt = lines[i].text;

// ===============================
// Layout: duas caixas
// ===============================
var center_y = gh * ui_center_y_ratio;

var bubble_w  = (gw * bubble_w_ratio);
var bubble_hh = bubble_h;
var gap       = bubble_gap;

var left_x1  = (gw * 0.5) - gap*0.5 - bubble_w;
var left_x2  = left_x1 + bubble_w;

var right_x1 = (gw * 0.5) + gap*0.5;
var right_x2 = right_x1 + bubble_w;

var by1 = center_y - bubble_hh * 0.5;
var by2 = by1 + bubble_hh;

// quem está falando?
var speaking_left = (spk == left_name);

// ===============================
// Retratos grandes (acima das caixas)
// ===============================
var psize = portrait_size;

// base Y acima da caixa
var base_py = by1 - psize - 12;

// posições base X
var pLx_base = left_x1 + portrait_pad;
var pRx_base = right_x2 - portrait_pad - psize;

// offsets independentes (esquerda pode mudar por parte A/B)
var dx_left = (dialog_part == 1) ? portrait_B_dx : portrait_A_dx;
var dy_left = (dialog_part == 1) ? portrait_B_dy : portrait_A_dy;

var pLx = pLx_base + dx_left;
var py_left = base_py + dy_left;

var pRx = pRx_base + portrait_mentor_dx;
var py_right = base_py + portrait_mentor_dy;

// desenha retrato esquerdo
if (spr_player_p != noone)
{
    var sxp = psize / sprite_get_width(spr_player_p);
    var syp = psize / sprite_get_height(spr_player_p);

    var aP = speaking_left ? alpha_active : alpha_inactive;
    draw_sprite_ext(spr_player_p, 0, pLx, py_left, sxp, syp, 0, c_white, aP);
}

// desenha retrato direito
if (spr_mentor != noone)
{
    var sxm = psize / sprite_get_width(spr_mentor);
    var sym = psize / sprite_get_height(spr_mentor);

    var aM = speaking_left ? alpha_inactive : alpha_active;
    draw_sprite_ext(spr_mentor, 0, pRx, py_right, sxm, sym, 0, c_white, aM);
}

// ===============================
// Caixas (esq/dir)
// ===============================
draw_set_alpha(bubble_alpha);
draw_set_color(c_black);
draw_rectangle(left_x1, by1, left_x2, by2, false);
draw_rectangle(right_x1, by1, right_x2, by2, false);

draw_set_alpha(bubble_border_alpha);
draw_set_color(c_white);
draw_rectangle(left_x1, by1, left_x2, by2, true);
draw_rectangle(right_x1, by1, right_x2, by2, true);

// ===============================
// Texto: vai para a caixa do falante
// ===============================
var shown = string_copy(txt, 1, tw_index);

draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

var tx1, tx2;

if (speaking_left)
{
    tx1 = left_x1 + portrait_pad;
    tx2 = left_x2 - portrait_pad;

    draw_text(tx1, by1 + 10, left_name + ":");
    draw_text_ext(tx1, by1 + 40, shown, 40, tx2 - tx1);
}
else
{
    tx1 = right_x1 + portrait_pad;
    tx2 = right_x2 - portrait_pad;

    draw_text(tx1, by1 + 10, right_name + ":");
    draw_text_ext(tx1, by1 + 40, shown, 40, tx2 - tx1);
}

// ===============================
// Hint (centro, embaixo)
// ===============================
draw_set_alpha(0.8);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_black);
draw_text(gw * 0.5, by2 + 14, hint);

// reset
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

// ===============================
// MINI TRANSIÇÃO "DO OUTRO LADO..."
// ===============================
if (part_switching)
{
    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);

    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(gw * 0.5, gh * 0.5, part_label);

    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}

/*

/// obj_dialogue - Draw GUI

var gw = display_get_gui_width();
var gh = display_get_gui_height();

if (!choice_mode && !message_mode && i >= array_length(lines)) exit;

var spk = lines[i].speaker;
var txt = lines[i].text;

// fonte (opcional)
if (fnt != -1) draw_set_font(fnt);

// ===============================
// Layout: duas caixas
// ===============================
var center_y = gh * ui_center_y_ratio;

var bubble_w  = (gw * bubble_w_ratio);
var bubble_hh = bubble_h;
var gap       = bubble_gap;

var left_x1  = (gw * 0.5) - gap*0.5 - bubble_w;
var left_x2  = left_x1 + bubble_w;

var right_x1 = (gw * 0.5) + gap*0.5;
var right_x2 = right_x1 + bubble_w;

var by1 = center_y - bubble_hh * 0.5;
var by2 = by1 + bubble_hh;

// quem está falando?
var speaking_left = (spk == left_name);

// ===============================
// Retratos grandes (acima das caixas)
// ===============================
var psize = portrait_size;

// base Y acima da caixa
var base_py = by1 - psize - 12;

// posições base X
var pLx_base = left_x1 + portrait_pad;
var pRx_base = right_x2 - portrait_pad - psize;

// offsets independentes
// offsets do retrato esquerdo dependem da parte (A ou B)
var dx_left = (dialog_part == 1) ? portrait_B_dx : portrait_A_dx;
var dy_left = (dialog_part == 1) ? portrait_B_dy : portrait_A_dy;

var pLx = pLx_base + dx_left;
var py_player = base_py + dy_left;


//var pLx = pLx_base + portrait_player_dx;
var pRx = pRx_base + portrait_mentor_dx;

//var py_player = base_py + portrait_player_dy;
var py_mentor = base_py + portrait_mentor_dy;

// desenha retrato esquerdo (spr_player_p)
if (spr_player_p != noone)
{
    var sxp = psize / sprite_get_width(spr_player_p);
    var syp = psize / sprite_get_height(spr_player_p);

    var aP = speaking_left ? alpha_active : alpha_inactive;
    draw_sprite_ext(spr_player_p, 0, pLx, py_player, sxp, syp, 0, c_white, aP);
}

// desenha retrato direito (spr_mentor)
if (spr_mentor != noone)
{
    var sxm = psize / sprite_get_width(spr_mentor);
    var sym = psize / sprite_get_height(spr_mentor);

    var aM = speaking_left ? alpha_inactive : alpha_active;
    draw_sprite_ext(spr_mentor, 0, pRx, py_mentor, sxm, sym, 0, c_white, aM);
}

// ===============================
// Caixas (esq/dir)
// ===============================
draw_set_alpha(bubble_alpha);
draw_set_color(c_black);
draw_rectangle(left_x1, by1, left_x2, by2, false);
draw_rectangle(right_x1, by1, right_x2, by2, false);

draw_set_alpha(bubble_border_alpha);
draw_set_color(c_white);
draw_rectangle(left_x1, by1, left_x2, by2, true);
draw_rectangle(right_x1, by1, right_x2, by2, true);

// ===============================
// Texto: vai para a caixa do falante
// ===============================
var shown = string_copy(txt, 1, tw_index);

draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

var tx1, tx2;

if (speaking_left)
{
    tx1 = left_x1 + portrait_pad;
    tx2 = left_x2 - portrait_pad;

    draw_text(tx1, by1 + 10, left_name + ":");
    draw_text_ext(tx1, by1 + 40, shown, 40, tx2 - tx1);
}
else
{
    tx1 = right_x1 + portrait_pad;
    tx2 = right_x2 - portrait_pad;

    draw_text(tx1, by1 + 10, right_name + ":");
    draw_text_ext(tx1, by1 + 40, shown, 40, tx2 - tx1);
}

// ===============================
// Hint (centro, embaixo)
// ===============================
draw_set_alpha(0.8);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_black);
draw_text(gw * 0.5, by2 + 14, hint);

// reset
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

// ===============================
// MINI TRANSIÇÃO "DO OUTRO LADO..."
// ===============================
if (part_switching)
{
    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);

    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(gw * 0.5, gh * 0.5, part_label);

    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
	
}

// ===============================
// Escolhas (2 caixas) no diálogo final
// ===============================
if (choice_mode)
{
    var cx = gw * 0.5;
    var cy = gh * 0.68;

    var x1a = cx - choice_gap*0.5 - choice_w;
    var y1a = cy - choice_h*0.5;
    var x2a = x1a + choice_w;
    var y2a = y1a + choice_h;

    var x1b = cx + choice_gap*0.5;
    var y1b = y1a;
    var x2b = x1b + choice_w;
    var y2b = y1b + choice_h;

    // fundo escurecido
    draw_set_alpha(0.55);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);

    draw_set_alpha(0.85);
    draw_set_color(c_black);
    draw_rectangle(x1a, y1a, x2a, y2a, false);
    draw_rectangle(x1b, y1b, x2b, y2b, false);

    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(x1a, y1a, x2a, y2a, true);
    draw_rectangle(x1b, y1b, x2b, y2b, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text((x1a+x2a)*0.5, (y1a+y2a)*0.5, choice_label);
    draw_text((x1b+x2b)*0.5, (y1b+y2b)*0.5, choice_label);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// ===============================
// Mensagem após clicar
// ===============================
if (message_mode)
{
    draw_set_alpha(0.70);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);

    var mw = gw * 0.70;
    var mh = 150;
    var mx1 = gw*0.5 - mw*0.5;
    var my1 = gh*0.5 - mh*0.5;
    var mx2 = mx1 + mw;
    var my2 = my1 + mh;

    draw_set_alpha(0.90);
    draw_set_color(c_black);
    draw_rectangle(mx1, my1, mx2, my2, false);

    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_rectangle(mx1, my1, mx2, my2, true);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(gw*0.5, gh*0.5, msg_text);

    draw_set_alpha(0.8);
    draw_set_valign(fa_top);
    draw_text(gw*0.5, gh*0.5 + 50, "Clique / ENTER / ESPAÇO");

    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}



/*
/// obj_dialogue - Draw GUI

var gw = display_get_gui_width();
var gh = display_get_gui_height();

if (i >= array_length(lines)) exit;

var spk = lines[i].speaker;
var txt = lines[i].text;

// fonte (opcional)
if (fnt != -1) draw_set_font(fnt);

// ===============================
// Layout: duas caixas
// ===============================
var center_y = gh * ui_center_y_ratio;

var bubble_w = (gw * bubble_w_ratio);
var bubble_hh = bubble_h;
var gap = bubble_gap;

// caixas alinhadas no centro horizontal do "miolo"
var left_x1  = (gw * 0.5) - gap*0.5 - bubble_w;
var left_x2  = left_x1 + bubble_w;

var right_x1 = (gw * 0.5) + gap*0.5;
var right_x2 = right_x1 + bubble_w;

var by1 = center_y - bubble_hh * 0.5;
var by2 = by1 + bubble_hh;

// ===============================
// Retratos grandes (um em cada lado, acima da caixa)
// ===============================
var psize = portrait_size;

var base_py = by1 - psize - 12;

var pLx = left_x1 + portrait_pad;
var pRx = right_x2 - portrait_pad - psize;

var py_player = base_py + portrait_player_dy; // só player
var py_mentor = base_py;                      // mentor normal

// draw player
draw_sprite_ext(spr_player_p, 0, pLx + portrait_player_dx, py_player, sxp, syp, 0, c_white, aP);

// draw mentor
draw_sprite_ext(spr_mentor, 0, pRx, py_mentor, sxm, sym, 0, c_white, aM);

// quem está falando? (define qual lado fica ativo)
var speaking_left = (spk == left_name);

// desenha retrato esquerdo (spr_player_p)
if (spr_player_p != noone)
{
    var sxp = psize / sprite_get_width(spr_player_p) ;
    var syp = psize / sprite_get_height(spr_player_p) ;

    var aP = speaking_left ? alpha_active : alpha_inactive;
    draw_sprite_ext(spr_player_p, 0, pLx, py, sxp, syp, 0, c_white, aP);
}

// desenha retrato direito (spr_mentor)
if (spr_mentor != noone)
{
    var sxm = psize / sprite_get_width(spr_mentor);
    var sym = psize / sprite_get_height(spr_mentor);

    var aM = speaking_left ? alpha_inactive : alpha_active;
    draw_sprite_ext(spr_mentor, 0, pRx, py, sxm, sym, 0, c_white, aM);
}

// ===============================
// Caixas (esq/dir)
// ===============================
draw_set_alpha(bubble_alpha);
draw_set_color(c_black);
draw_rectangle(left_x1, by1, left_x2, by2, false);
draw_rectangle(right_x1, by1, right_x2, by2, false);

draw_set_alpha(bubble_border_alpha);
draw_set_color(c_white);
draw_rectangle(left_x1, by1, left_x2, by2, true);
draw_rectangle(right_x1, by1, right_x2, by2, true);

// ===============================
// Texto: vai para a caixa do falante
// ===============================
var shown = string_copy(txt, 1, tw_index);

draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

var tx1, tx2;

if (speaking_left)
{
    tx1 = left_x1 + portrait_pad;
    tx2 = left_x2 - portrait_pad;

    draw_text(tx1, by1 + 10, left_name + ":");
    draw_text_ext(tx1, by1 + 40, shown, 18, tx2 - tx1);
}
else
{
    tx1 = right_x1 + portrait_pad;
    tx2 = right_x2 - portrait_pad;

    draw_text(tx1, by1 + 10, right_name + ":");
    draw_text_ext(tx1, by1 + 40, shown, 18, tx2 - tx1);
}

// ===============================
// Hint (centro, embaixo)
// ===============================
draw_set_alpha(0.8);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text(gw * 0.5, by2 + 14, hint);

// reset
draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

// ===============================
// MINI TRANSIÇÃO "DO OUTRO LADO..."
// ===============================
if (part_switching)
{
    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gw, gh, false);

    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(gw*0.5, gh*0.5, part_label);

    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}


/*

var w = display_get_gui_width();
var h = display_get_gui_height();

// caixa
var x1 = margin;
var y1 = h - box_h - margin;
var x2 = w - margin;
var y2 = h - margin;

// fundo da caixa
draw_set_alpha(0.85);
draw_set_color(c_black);
draw_rectangle(x1, y1, x2, y2, false);

// borda
draw_set_alpha(1);
draw_set_color(c_white);
draw_rectangle(x1, y1, x2, y2, true);

// sem fala? sai
if (i >= array_length(lines)) exit;

// fala atual
var spk = lines[i].speaker;
var txt = lines[i].text;

// fonte (opcional)
if (fnt != -1) draw_set_font(fnt);

// ===============================
// POSIÇÕES DOS RETRATOS
// ===============================
var px_left  = x1 + portrait_pad;
var px_right = x2 - portrait_pad - portrait_size;
var py       = y1 + portrait_pad; // <-- AQUI define o py

// quem está falando
var speaker_is_player = (spk == player_name);

// fundos dos retratos (opcional)
draw_set_alpha(1);
draw_set_color(c_dkgray);
//draw_rectangle(px_left - 4,  py - 4, px_left + portrait_size + 4,  py + portrait_size + 4, false);
//draw_rectangle(px_right - 4, py - 4, px_right + portrait_size + 4, py + portrait_size + 4, false);

// ===============================
// DESENHA RETRATOS (alpha direto)
// ===============================
draw_set_color(c_white);

if (spr_player_p != noone)
{
    var sxp = 10 //portrait_size / sprite_get_width(spr_player_p);
    var syp = 10//portrait_size / sprite_get_height(spr_player_p);

    var aP = speaker_is_player ? alpha_active : alpha_inactive;
    draw_sprite_ext(spr_player_p, 0, px_left+40, py+40, sxp, syp, 0, c_white, aP);
}

if (spr_mentor != noone)
{
    var sxm = portrait_size / sprite_get_width(spr_mentor);
    var sym = portrait_size / sprite_get_height(spr_mentor);

    var aM = speaker_is_player ? alpha_inactive : alpha_active;
    draw_sprite_ext(spr_mentor, 0, px_right, py, sxm, sym, 0, c_white, aM);
}

// ===============================
// TEXTO (entre os retratos)
// ===============================
var text_x1 = x1 + portrait_pad + portrait_size + 16;
var text_x2 = x2 - portrait_pad - portrait_size - 16;

draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

// nome
draw_text(text_x1, y1 + 12, spk + ":");

// fala com quebra
var shown = string_copy(txt, 1, tw_index);
draw_text_ext(text_x1, y1 + 44, shown, 18, text_x2 - text_x1);

// hint
draw_set_alpha(0.8);
draw_text(x2 - 320, y2 - 28, hint);
draw_set_alpha(1);

// reset
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);



// ===============================
// MINI TRANSIÇÃO "DO OUTRO LADO..."
// ===============================
if (part_switching)
{
    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);

    // texto no centro
    draw_set_alpha(part_fade_alpha);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(display_get_gui_width()*0.5, display_get_gui_height()*0.5, part_label);

    // reset
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}




/*
// fundo da caixa
var w = display_get_gui_width();
var h = display_get_gui_height();

var x1 = margin;
var y1 = h - box_h - margin;
var x2 = w - margin;
var y2 = h - margin;

// caixa
draw_set_alpha(0.85);
draw_set_color(c_black);
draw_rectangle(x1, y1, x2, y2, false);

// borda
draw_set_alpha(1);
draw_set_color(c_white);
draw_rectangle(x1, y1, x2, y2, true);

// texto da fala atual
if (i < array_length(lines))
{
   var spk = lines[i].speaker;
var txt = lines[i].text;

// decide qual retrato
var spr = noone;
var portrait_side = "left";

if (spk == "Você") {
    spr = spr_player_p;
    portrait_side = "left";
} else {
    spr = spr_mentor;
    portrait_side = "right"; // mentor do outro lado fica bem legal
}

// área interna do box
var inner_x1 = x1 + 16;
var inner_y1 = y1 + 12;
var inner_x2 = x2 - 16;

// desenha retrato
if (spr != noone)
{
    var px, py;
    py = y1 + portrait_pad;

    if (portrait_side == "left") {
        px = x1 + portrait_pad;
    } else {
        px = x2 - portrait_pad - portrait_size;
    }

    // fundo do retrato (opcional)
    draw_set_alpha(1);
    draw_set_color(c_dkgray);
    draw_rectangle(px - 4, py - 4, px + portrait_size + 4, py + portrait_size + 4, false);

    // sprite escalado para caber no quadrado
    var sx = portrait_size / sprite_get_width(spr);
    var sy = portrait_size / sprite_get_height(spr);
    draw_set_color(c_white);
    draw_sprite_ext(spr, 0, px, py, sx, sy, 0, c_white, 1);
}

// define área do texto considerando o retrato
var text_x1 = inner_x1;
var text_x2 = inner_x2;

if (spr != noone)
{
    if (portrait_side == "left") {
        text_x1 = x1 + portrait_pad + portrait_size + 16;
    } else {
        text_x2 = x2 - portrait_pad - portrait_size - 16;
    }
}

// nome do personagem
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

draw_text(text_x1, inner_y1, spk + ":");

// texto quebrado
draw_text_ext(text_x1, inner_y1 + 32, txt, 18, text_x2 - text_x1);

// hint
draw_set_alpha(0.8);
draw_text(x2 - 300, y2 - 26, hint);
draw_set_alpha(1);
}

*/


