/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor




/// obj_dialogue - Create

// índice da fala atual
i = 0;

// estilo do box (agora teremos duas caixas: esquerda e direita)
margin = 24;
box_h = 170; // um pouco maior pra caber melhor

// fonte (opcional)
fnt = fnt_dialogo;

// portraits maiores
portrait_size = 550;   // maior (ajuste se quiser 128/160)
portrait_pad  = 16;

// destaque retratos
alpha_active = 1;
alpha_inactive = 0.15;

// hint
hint = "Pressione ESPAÇO/ENTER para continuar";
cooldown = 0;

// --- Typewriter ---
tw_index = 0;
tw_speed = 1;
tw_speed_fast = 3;
tw_done = false;

portrait_A_dx = 40;   // Você (parte 0)
portrait_A_dy = 450;

portrait_B_dx = -220;  // Alter (parte 1) - ajuste aqui
portrait_B_dy = 170;

portrait_mentor_dx = 210;
portrait_mentor_dy = 170;



/*
portrait_player_dx = 40;
portrait_player_dy = 450;
portrait_mentor_dx = 0;
portrait_mentor_dy = 0;
*/

// destino default seguro
next_room = rm_fase;

// --- Mini transição entre partes ---
part_switching = false;
part_timer = 0;

part_fade_len = 60;     // recomendo 60 (~1s). Você estava com 120, ok também.
part_fade_alpha = 0;

part_label = "EM ALGUM OUTRO LUGAR...";


// caixas no meio da tela, uma à esquerda e outra à direita
ui_center_y_ratio = 0.68; // 0.5 = meio da tela, 0.68 fica mais “embaixo” como VN
bubble_w_ratio = 0.44;    // largura relativa de cada caixa
bubble_h = box_h;
bubble_gap = 22;          // distância entre as duas caixas

bubble_alpha = 0.80;
bubble_border_alpha = 1.0;

// cores
bubble_left_bg  = c_black;
bubble_right_bg = c_black;
bubble_border   = c_white;
bubble_text     = c_white;


// DIALOGO FINAL (room final)

if (room == rm_dialogo_final)
{
    // retratos do final (se quiser pode trocar)
    spr_player_p = spr_portrait_player;
    spr_mentor   = spr_portrait_alter;

    // quem é "o player" (para o destaque/alpha funcionar)
    player_name = "CHARCOT";

    // diálogo único do final
    lines = [
        { speaker: "ANTI-CHARCOT",     text: "Annh...Tenho que entregar uma mensagem para alguém...é você?" },
        { speaker: "CHARCOT", text: ".....Na verdade, eu que precisaria entregar uma mensagem. Falaram-me que deveria encontrar o neurônio nessa encruzilhada!" },
        { speaker: "ANTI-CHARCOT",     text: "Que estranho...Bom, talvez devamos trocar nossas mensagens então" },
		{ speaker: "CHARCOT",     text: "Talvez seja o que eles queiram, de fato." }
    ];

    next_room = rm_creditos;

    // nada de 2 partes aqui
    dialog_part = 0;
    dialogues = [];

    // lados (quem aparece na caixa esquerda/direita)
    left_name  = "CHARCOT";
    right_name = "ANTI-CHARCOT";
}

// DIALOGO INICIAL (2 partes)

else
{
    // retratos parte 0 (Você x Mentor)
    spr_player_A = spr_portrait_player;
    spr_mentor_A = spr_portrait_mentor;

    // retratos parte 1 (Alter x Mentor do Alter)
    // se ainda não tiver sprite, reaproveite:
    spr_player_B = spr_portrait_alter;
    spr_mentor_B = spr_portrait_mentor_alter; // pode ser o mesmo do mentor, mas precisa existir!

    // nomes
    playerA_name = "CHARCOT";
    playerB_name = "ANTI-CHARCOT";

    // duas partes
    dialogues = array_create(2);

    dialogues[0] = [
        { speaker: "CHARCOT",     text: "Que bom estar de fooolga..." },
        { speaker: "DEJERINE", text: "CHARCOOOT!! Desde quando um neurônio tira folga?! Preciso que você entregue uma mensagem super confidencial!" },
        { speaker: "CHARCOT",     text: "Como assim?" },
        { speaker: "DEJERINE", text: "Não faça perguntas! Não temos tempo! Vá! Siga! Vc saberá onde se conectar!" },
		{ speaker: "DEJERINE", text: "SÓ TOME CUIDADO ONDE PISA! Algumas vias vão gastar sua mielina, outras vão fazer você precisar de esforço maior que o necessário e algumas podem até te fazer voltar para o começo!" }
    ];

    dialogues[1] = [
        { speaker: "ANTI-CHARCOT",    text: "..." },
        { speaker: "ANTI-DEJERINE", text: "Chaaaarc!!! Me mandaram entregar esse envelope para você! Super secreto! Entregar AGOOOORA!" },
        { speaker: "ANTI-CHARCOT",    text: "Afff. Alguma orientação?" },
		{ speaker: "ANTI-DEJERINE",    text: "Nada! Se vira! Fique de olho nas suas AÇÕES e na sua MIELINA" }
    ];

    dialog_part = 0;

    // começa pela parte 0
    lines = dialogues[dialog_part];

    // retratos e nome usados pelo Draw (inicialmente parte 0)
    spr_player_p = spr_player_A;
    spr_mentor   = spr_mentor_A;
    player_name  = playerA_name;

    // lados (caixa esquerda/direita)
    // Parte 0: 
    left_name  = "CHARCOT";
    right_name = "DEJERINE";

    // quando terminar as duas partes, vai pra fase
    next_room = rm_fase;
}


// --- Pós-diálogo final: 
choice_mode = false;     // mostra as 2 caixas
message_mode = false;    // mostra a mensagem
choice_done = false;

msg_text = "VIDEO-GAME É TUDO DE BOM!";

choice_label = "Abrir envelope";

// layout das caixas
choice_w = 260;
choice_h = 70;
choice_gap = 40;


// Para a BGM ao entrar no diálogo final
if (room == rm_dialogo_final)
{
    if (variable_global_exists("bgm_id") && global.bgm_id != -1)
    {
        audio_stop_sound(global.bgm_id);
        global.bgm_id = -1;
    }
}




