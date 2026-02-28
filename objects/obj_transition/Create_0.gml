/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// obj_transition - Create
alpha = 0;
speed = 0.01; // ajuste (0.03 mais lento / 0.1 mais rápido)

state = "fade_out";   // "fade_out" -> troca room -> "fade_in"
target_room = noone;

active = false;       // só começa quando mandarmos


// Texto
label = "";                 // ex: "FASE 2"
label_sub = "";             // opcional: "Entre Dois Mundos"
label_font = -1;            // se você tiver uma fonte, ex: fnt_ui
label_color = c_white;

