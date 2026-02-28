/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Evitando eles se duplicarem
persistent= false;

// referência ao controller 
ctl = noone;
objeto_controlador = noone;

// Sou o principal
is_main = true;   // padrão // 0 = A, 1 = B (default)
world_id = 0;     // padrão
image_blend = c_white;


// posição inicial em grid
grid_x = 1;
grid_y = 1;

//actions = 10;
//hp = 3;

is_moving = false;
move_speed = 8;

// posição/targets provisórios (serão corrigidos quando achar o controller)
x = 0;
y = 0;
target_x = x;
target_y = y;

// Recebendo comando do cérebro do jogo

pending_dx = 0;
pending_dy = 0;
has_pending_move = false;

// visual
visible = true;
image_alpha = 1;
depth = -100;


