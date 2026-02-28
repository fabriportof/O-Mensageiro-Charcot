/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (won || lost) exit;
if (!instance_exists(playerA) || !instance_exists(playerB)) exit;
if (playerA.is_moving || playerB.is_moving) exit;

var dx = 0, dy = 0;
if (keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A"))) dx = -1;
else if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) dx = 1;
else if (keyboard_check_pressed(vk_up)    || keyboard_check_pressed(ord("W"))) dy = -1;
else if (keyboard_check_pressed(vk_down)  || keyboard_check_pressed(ord("S"))) dy = 1;
if (dx == 0 && dy == 0) exit;

// pega tiles de destino
var wA = get_world(0);
var wB = get_world(1);

var a_nx = playerA.grid_x + dx;
var a_ny = playerA.grid_y + dy;

var b_nx = playerB.grid_x - dx;
var b_ny = playerB.grid_y - dy;

// valida bounds/parede (se bater, aquele mundo "não move")
// custo só considera mundos que realmente podem mover
var costA = 0;
var canA = true;
if (a_nx < 0 || a_ny < 0 || a_nx >= wA.grid_w || a_ny >= wA.grid_h) canA = false;
else if (wA.terrain[# a_nx, a_ny] == TILE_WALL) canA = false;
else costA = tile_action_cost(wA.terrain[# a_nx, a_ny]);

var costB = 0;
var canB = true;
if (b_nx < 0 || b_ny < 0 || b_nx >= wB.grid_w || b_ny >= wB.grid_h) canB = false;
else if (wB.terrain[# b_nx, b_ny] == TILE_WALL) canB = false;
else costB = tile_action_cost(wB.terrain[# b_nx, b_ny]);

// se nenhum pode mover, não gasta ação
if (!canA && !canB) exit;

// custo final: MAIOR custo entre os que podem mover
var final_cost = max(costA, costB);

// Regra nova:
// - se actions_shared == 0, não pode agir
if (actions_shared <= 0) exit;

if (canA || canB) {
    audio_play_sound(snd_step, 1, false);
}

// pode agir mesmo sem ter o suficiente:
// desconta, mas não deixa ficar negativo
actions_shared = max(0, actions_shared - final_cost);

// manda ordem apenas pra quem pode mover
if (canA) {
    playerA.pending_dx = dx;
    playerA.pending_dy = dy;
    playerA.has_pending_move = true;
}
if (canB) {
    playerB.pending_dx = -dx;
    playerB.pending_dy = -dy;
    playerB.has_pending_move = true;
}

if (flashA > 0) flashA-=10;
if (flashB > 0) flashB-=10;


/*
if (won || lost) exit;

// garanta que as refs existem
if (!instance_exists(playerA) || !instance_exists(playerB)) exit;

// impede enviar novo comando enquanto alguém anima
if (playerA.is_moving || playerB.is_moving) exit;

var dx = 0, dy = 0;

if (keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A"))) dx = -1;
else if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) dx = 1;
else if (keyboard_check_pressed(vk_up)    || keyboard_check_pressed(ord("W"))) dy = -1;
else if (keyboard_check_pressed(vk_down)  || keyboard_check_pressed(ord("S"))) dy = 1;

if (dx == 0 && dy == 0) exit;

// manda ordem pro A
playerA.pending_dx = dx;
playerA.pending_dy = dy;
playerA.has_pending_move = true;

// manda ordem invertida pro B
playerB.pending_dx = -dx;
playerB.pending_dy = -dy;
playerB.has_pending_move = true;

// DEBUG: mostra se detectou input
if (keyboard_check_pressed(vk_left))  show_debug_message("LEFT");
if (keyboard_check_pressed(vk_right)) show_debug_message("RIGHT");
if (keyboard_check_pressed(vk_up))    show_debug_message("UP");
if (keyboard_check_pressed(vk_down))  show_debug_message("DOWN");
*/

