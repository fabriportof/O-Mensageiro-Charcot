/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
// garante referência ao controller
// garante referência ao controller



// --- pega controller / trava win/lose ---
if (ctl == noone)
{
    if (room == rm_fase) objeto_controlador = obj_controller;
	if (room == rm_fase2) objeto_controlador = obj_controller2;
	if (room == rm_fase3) objeto_controlador = obj_controller3;
	if (room== rm_fase4) objeto_controlador = obj_controller4;
	if (room== rm_fase5) objeto_controlador = obj_controller5;
	if (room== rm_fase6) objeto_controlador = obj_controller6;
	if (room== rm_bonus) objeto_controlador = obj_controller_bonus;
	
	//ctl = instance_find(obj_controller, 0);
	ctl = objeto_controlador;
    if (ctl == noone) exit;

    // mundo do player
    var w = ctl.get_world(world_id);

    // spawn 
    if (world_id == 0) { grid_x = ctl.startAx; grid_y = ctl.startAy; }
    else              { grid_x = ctl.startBx; grid_y = ctl.startBy; }

    x = w.offset_x + grid_x * global.cell;
    y = w.offset_y + grid_y * global.cell;
    target_x = x;
    target_y = y;
}

if (ctl.won || ctl.lost) exit;

// --- anima movimento 
if (is_moving)
{
    var dxm = target_x - x;
    var dym = target_y - y;

    var step_amt = move_speed;

    if (abs(dxm) <= step_amt && abs(dym) <= step_amt)
    {
        x = target_x;
        y = target_y;
        is_moving = false;
		
		// Se caiu no TILE_BACK, volta pro start
			var wchk = ctl.get_world(world_id);
			var cur_tile = wchk.terrain[# grid_x, grid_y];

			if (cur_tile == ctl.TILE_BACK)
			{
			    // flash
			    var len = 10;
			    if (variable_instance_exists(ctl, "flash_len")) len = ctl.flash_len;

			    if (world_id == 0) ctl.flashA = len;
			    else              ctl.flashB = len;

			    // teleporta
			    go_to_start();

			   
			    // Vitória tem prioridade (se por algum motivo estiver em goal duplo)
			    ctl.check_dual_goal_win();
			    if (ctl.won) exit;

			    if (!ctl.lost && ctl.actions_shared <= 0)
			    {
			        ctl.lost = true;
			        ctl.alarm[1] = room_speed;
			    }

			    exit;
			}

        // vitória/derrota (ajuste sua regra: só A? ou ambos?)
        ctl.check_dual_goal_win();
		
		if (ctl.won) exit;

        // derrota
        // derrota por HP sempre vale
if (!ctl.lost && hp <= 0)
{
    ctl.lost = true;
    ctl.alarm[1] = room_speed;
    exit;
}

// derrota por ações só se NÃO estiver em vitória
if (!ctl.lost && ctl.actions_shared <= 0 && !ctl.is_both_on_goal())
{
    ctl.lost = true;
    ctl.alarm[1] = room_speed;
    exit;
}
    }
    else
    {
        x += clamp(dxm, -step_amt, step_amt);
        y += clamp(dym, -step_amt, step_amt);
    }
    exit;
}

/*
// derrota imediata 
if (!ctl.lost && ctl.actions_shared <= 0)
{
    ctl.lost = true;
    ctl.alarm[1] = room_speed;
    exit;
}
*/
// ===============================
// AQUI MUDA: sem teclado!
// só executa se tiver ordem
// ===============================
if (!has_pending_move) exit;

var dir_x = pending_dx;
var dir_y = pending_dy;
has_pending_move = false; // consome a ordem

// mundo atual do player
var world = ctl.get_world(world_id);

// destino
var nx = grid_x + dir_x;
var ny = grid_y + dir_y;

// bounds
if (nx < 0 || ny < 0 || nx >= world.grid_w || ny >= world.grid_h) exit;

// parede?
if (world.terrain[# nx, ny] == ctl.TILE_WALL) exit;

// tile
var tile = world.terrain[# nx, ny];

// custo
var cost = ctl.tile_action_cost(tile);

//if (ctl.actions_shared < cost) exit;
//ctl.actions_shared -= cost;

// efeito do tile
ctl.apply_tile_effect(tile, id);

// derrota após custo/dano
// derrota após dano: HP sempre vale
if (!ctl.lost && hp <= 0)
{
    ctl.lost = true;
    ctl.alarm[1] = room_speed;
    exit;
}

// move
grid_x = nx;
grid_y = ny;

target_x = world.offset_x + grid_x * global.cell;
target_y = world.offset_y + grid_y * global.cell;
is_moving = true;




