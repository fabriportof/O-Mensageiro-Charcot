/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// obj_controller_bonus - Step (3 grids: A, B, C)
// Regra: B = inverso, C = (dy, dx)

if (won || lost) exit;
if (!instance_exists(playerA) || !instance_exists(playerB) || !instance_exists(playerC)) exit;

// só aceita novo comando quando ninguém está animando
if (playerA.is_moving || playerB.is_moving || playerC.is_moving) exit;

// input
var dx = 0, dy = 0;
if (keyboard_check_pressed(vk_left)  || keyboard_check_pressed(ord("A"))) dx = -1;
else if (keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"))) dx = 1;
else if (keyboard_check_pressed(vk_up)    || keyboard_check_pressed(ord("W"))) dy = -1;
else if (keyboard_check_pressed(vk_down)  || keyboard_check_pressed(ord("S"))) dy = 1;
if (dx == 0 && dy == 0) exit;

// pega worlds
var wA = get_world(0);
var wB = get_world(1);
var wC = get_world(2);

// destinos
var a_nx = playerA.grid_x + dx;
var a_ny = playerA.grid_y + dy;

var b_nx = playerB.grid_x - dx;
var b_ny = playerB.grid_y - dy;

// C = (dy, dx)
var c_dx = dy;
var c_dy = dx;

var c_nx = playerC.grid_x + c_dx;
var c_ny = playerC.grid_y + c_dy;

// valida A
var costA = 0;
var canA = true;
if (a_nx < 0 || a_ny < 0 || a_nx >= wA.grid_w || a_ny >= wA.grid_h) canA = false;
else if (wA.terrain[# a_nx, a_ny] == TILE_WALL) canA = false;
else costA = tile_action_cost(wA.terrain[# a_nx, a_ny]);

// valida B
var costB = 0;
var canB = true;
if (b_nx < 0 || b_ny < 0 || b_nx >= wB.grid_w || b_ny >= wB.grid_h) canB = false;
else if (wB.terrain[# b_nx, b_ny] == TILE_WALL) canB = false;
else costB = tile_action_cost(wB.terrain[# b_nx, b_ny]);

// valida C
var costC = 0;
var canC = true;
if (c_nx < 0 || c_ny < 0 || c_nx >= wC.grid_w || c_ny >= wC.grid_h) canC = false;
else if (wC.terrain[# c_nx, c_ny] == TILE_WALL) canC = false;
else costC = tile_action_cost(wC.terrain[# c_nx, c_ny]);

// se nenhum pode mover, não gasta ação
if (!canA && !canB && !canC) exit;

// custo final: maior custo entre os que podem mover
var final_cost = max(costA, max(costB, costC));

// regra flexível: se tem 0 ações, não move; senão desconta sem ficar negativo
if (actions_shared <= 0) exit;
actions_shared = max(0, actions_shared - final_cost);

// toca som de passo (opcional)
if (asset_get_index("snd_step") != -1) audio_play_sound(snd_step, 1, false);

// manda ordens só pra quem pode mover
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
if (canC) {
    playerC.pending_dx = c_dx; // (dy, dx)
    playerC.pending_dy = c_dy;
    playerC.has_pending_move = true;
}

// timers de flash (decrementa 1 por frame)
if (flashA > 0) flashA--;
if (flashB > 0) flashB--;
if (flashC > 0) flashC--;