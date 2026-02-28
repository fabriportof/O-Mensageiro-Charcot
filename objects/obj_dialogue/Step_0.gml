/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// obj_dialogue - Step

if (cooldown > 0) cooldown--;



// ===============================
// Pós-diálogo final: escolhas/mensagem
// ===============================
if (choice_mode || message_mode)
{
    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);
    var click = mouse_check_button_pressed(mb_left);
    var keynext = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

    // caixas no centro da tela
    var cx = display_get_gui_width() * 0.5;
    var cy = display_get_gui_height() * 0.68;

    var x1a = cx - choice_gap*0.5 - choice_w;
    var y1a = cy - choice_h*0.5;
    var x2a = x1a + choice_w;
    var y2a = y1a + choice_h;

    var x1b = cx + choice_gap*0.5;
    var y1b = y1a;
    var x2b = x1b + choice_w;
    var y2b = y1b + choice_h;

    // Se está mostrando as escolhas
    if (choice_mode)
    {
        if (click)
        {
            var overA = (mx >= x1a && mx <= x2a && my >= y1a && my <= y2a);
            var overB = (mx >= x1b && mx <= x2b && my >= y1b && my <= y2b);

            if (overA || overB)
            {
                // clicou em uma caixa -> mostra mensagem
                choice_mode = false;
                message_mode = true;
                choice_done = true;
            }
        }

        exit; // trava typewriter/avanço enquanto escolha está ativa
    }

    // Se está mostrando a mensagem
    if (message_mode)
    {
        if (click || keynext)
        {
            // agora pode ir pros créditos
            var tr2;
            if (!instance_exists(obj_transition))
                tr2 = instance_create_depth(0, 0, -100000, obj_transition);
            else
                tr2 = instance_find(obj_transition, 0);

            with (tr2)
            {
                target_room = rm_creditos; // direto pros créditos
                label = "";
                state = "fade_out";
                alpha = 0;
                active = true;
            }

            instance_destroy();
        }

        exit;
    }
}

// mini transição entre partes
if (part_switching)
{
    part_timer--;

    var t = 1 - (part_timer / part_fade_len); // 0..1
    var tri = 1 - abs(2*t - 1);               // 0..1..0
    part_fade_alpha = tri;

    if (part_timer <= 0)
    {
        part_switching = false;
        part_fade_alpha = 0;

        tw_index = 0;
        tw_done = false;
    }

    exit;
}

if (i >= array_length(lines)) exit;

var spk = lines[i].speaker;
var txt = lines[i].text;

var spd = keyboard_check(vk_shift) ? tw_speed_fast : tw_speed;

if (!tw_done)
{
    tw_index += spd;

    var len = string_length(txt);
    if (tw_index >= len)
    {
        tw_index = len;
        tw_done = true;
    }
}

var pressed = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);

if (pressed && cooldown <= 0)
{
    cooldown = 6;

    if (!tw_done)
    {
        tw_index = string_length(txt);
        tw_done = true;
        exit;
    }

    i++;

    if (i >= array_length(lines))
    {
        // troca para parte 1 (somente no diálogo inicial)
        if (room != rm_dialogo_final && is_array(dialogues) && array_length(dialogues) > 0)
        {
            if (dialog_part == 0)
            {
                dialog_part = 1;
                lines = dialogues[dialog_part];

                spr_player_p = spr_player_B;
                spr_mentor   = spr_mentor_B;
                player_name  = playerB_name;

                left_name  = playerB_name;
                right_name = "ANTI-DEJERINE";

                i = 0;

                part_switching = true;
                part_timer = part_fade_len;
                part_fade_alpha = 0;

                tw_index = 0;
                tw_done = false;

                exit;
            }
        }

       // terminou tudo -> escolhas (só no diálogo final) ou ir para next_room
if (room == rm_dialogo_final && !choice_done)
{
    choice_mode = true;
    message_mode = false;
    exit;
}

// fluxo normal: vai para next_room
var tr;
if (!instance_exists(obj_transition))
    tr = instance_create_depth(0, 0, -100000, obj_transition);
else
    tr = instance_find(obj_transition, 0);

with (tr)
{
    target_room = other.next_room; // <-- usa o next_room certo (rm_fase ou rm_creditos)
    label = "";
    state = "fade_out";
    alpha = 0;
    active = true;
}

instance_destroy();
exit;
	}
   // próxima linha -> reset typewriter
    tw_index = 0;
    tw_done = false;
}



/*

if (cooldown > 0) cooldown--;

// Se estiver fazendo mini transição, só anima e sai
if (part_switching)
{
    part_timer--;

    // fade in/out: 0->1->0 (triangular)
    var t = 1 - (part_timer / part_fade_len); // 0..1
    var tri = 1 - abs(2*t - 1);               // 0..1..0
    part_fade_alpha = tri;

    if (part_timer <= 0)
    {
        part_switching = false;
        part_fade_alpha = 0;

        // libera typewriter
        tw_index = 0;
        tw_done = false;
    }

    exit;
}

if (i >= array_length(lines)) exit;

var spk = lines[i].speaker;
var txt = lines[i].text;

// velocidade (segurar shift acelera)
var spd = keyboard_check(vk_shift) ? tw_speed_fast : tw_speed;

// atualiza typewriter
if (!tw_done)
{
    tw_index += spd;

    var len = string_length(txt);
    if (tw_index >= len)
    {
        tw_index = len;
        tw_done = true;
    }
}

// input
var pressed = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);

if (pressed && cooldown <= 0)
{
    cooldown = 6;

    // se ainda está digitando, revela tudo
    if (!tw_done)
    {
        tw_index = string_length(txt);
        tw_done = true;
        exit;
    }

    // se já terminou a linha, avança
    i++;

    // terminou o bloco atual?
    if (i >= array_length(lines))
    {
        // ==========================
        // CASO 1: diálogo inicial (2 partes)
        // ==========================
        if (room != rm_dialogo_final && is_array(dialogues) && array_length(dialogues) > 0)
        {
            if (dialog_part == 0)
            {
                // prepara a parte 1
                dialog_part = 1;
                lines = dialogues[dialog_part];

                // troca retratos / destaque
                spr_player_p = spr_player_B;
                spr_mentor   = spr_mentor_B;
                player_name  = playerB_name;

                // agora a conversa é Alter (esq) x Estranho (dir)
                left_name  = playerB_name;
                right_name = "Estranho";

                // começa do início da parte 1
                i = 0;

                // inicia mini transição
                part_switching = true;
                part_timer = part_fade_len;
                part_fade_alpha = 0;

                // typewriter reset
                tw_index = 0;
                tw_done = false;

                exit;
            }
        }

        // ==========================
        // CASO 2: terminou tudo -> ir para next_room
        // ==========================
        var dest = next_room;
        // fallback extra
        if (!variable_instance_exists(id, "next_room")) dest = rm_fase;

        var tr;
        if (!instance_exists(obj_transition))
            tr = instance_create_depth(0, 0, -100000, obj_transition);
        else
            tr = instance_find(obj_transition, 0);

        with (tr)
        {
            target_room = other.dest;
            label = "";
            state = "fade_out";
            alpha = 0;
            active = true;
        }

        instance_destroy();
        exit;
    }

    // próxima linha -> reset typewriter
    tw_index = 0;
    tw_done = false;
}



/*

/// obj_dialogue - Step

if (cooldown > 0) cooldown--;

// Se estiver fazendo mini transição, só anima e sai
if (part_switching)
{
    part_timer--;

    // fade in/out: 0->1->0
    var t = 1 - (part_timer / part_fade_len); // 0..1
    // cria uma curva triangular: sobe até metade e desce
    var tri = 1 - abs(2*t - 1); // 0..1..0
    part_fade_alpha = tri;

    if (part_timer <= 0)
    {
        part_switching = false;
        part_fade_alpha = 0;

        // já deixou a parte 1 pronta no momento que iniciou a transição
        // agora só libera o typewriter da primeira fala
        tw_index = 0;
        tw_done = false;
    }

    exit;
}



if (i >= array_length(lines)) exit;

var spk = lines[i].speaker;
var txt = lines[i].text;

// velocidade (segurar shift acelera)
var spd = keyboard_check(vk_shift) ? tw_speed_fast : tw_speed;

// atualiza typewriter
if (!tw_done)
{
    tw_index += spd;

    var len = string_length(txt);
    if (tw_index >= len)
    {
        tw_index = len;
        tw_done = true;
    }
}

// input
var pressed = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);

if (pressed && cooldown <= 0)
{
    cooldown = 6;

    // se ainda está digitando, revela tudo
    if (!tw_done)
    {
        tw_index = string_length(txt);
        tw_done = true;
        exit;
    }

    // se já terminou a linha, avança
    i++;

    // terminou o bloco atual?
    if (i >= array_length(lines))
    {
        // ==========================
        // CASO 1: diálogo inicial (2 partes)
        // ==========================
        if (room != rm_dialogo_final && array_length(dialogues) > 0)
        {
            // se estava na parte 0, troca para parte 1
            if (dialog_part == 0)
		{
		    // prepara a parte 1
		    dialog_part = 1;
		    lines = dialogues[dialog_part];

		    spr_player_p = spr_player_B;
		    spr_mentor   = spr_mentor_B;
		    player_name  = playerB_name;

		    // começa do início da parte 1
		    i = 0;

		    // inicia mini transição (bloqueia input)
		    part_switching = true;
		    part_timer = part_fade_len;
		    part_fade_alpha = 0;

		    // typewriter ficará liberado quando transição acabar
		    tw_index = 0;
		    tw_done = false;

		    exit;
}
        }

        // ==========================
        // CASO 2: terminou tudo -> ir para next_room
        // ==========================
        var tr;
        if (!instance_exists(obj_transition)) {
            tr = instance_create_layer(0, 0, "Instances", obj_transition);
        } else {
            tr = instance_find(obj_transition, 0);
        }


		var dest = rm_fase;
		if (variable_instance_exists(id, "next_room")) dest = next_room;
        with (tr)
        {
            target_room = other.next_room; 
            label = ""; // opcional: "FASE 1"
            state = "fade_out";
            alpha = 0;
            active = true;
        }

        instance_destroy();
        exit;
    }

    // próxima linha -> reset typewriter
    tw_index = 0;
    tw_done = false;
}




