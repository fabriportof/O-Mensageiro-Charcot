/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


/// obj_credits - Create

// Texto dos créditos 
credits = [
    "OBRIGADO POR JOGAR!",
    "",
    "O MENSAGEIRO CHARCOT",
    "",
    "Design & Programação",
    "DOC_KALANGO",
    "",
    "Arte",
    "DOC_KALANGO",
    "",
    "Som & Música",
    "DOC_KALANGO",
    "",
    "Agradecimentos",
    "NoneJam 12",
    "",
    
];

// rolagem
speed = 1.0;               // pixels por step
line_gap = 34;             // distância entre linhas
top_padding = 40;          // espaço no topo
start_y = display_get_gui_height() + 40;
y = start_y;

// comportamento
loop_to_room = rm_bonus; // ou rm_fase / rm_menu — ajuste!
can_exit = false;

// visual
fnt = -1; // ou sua fonte, ex: fnt_ui



