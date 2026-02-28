/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// obj_controller_bonus - Create  (3 grids: A, B, C)

persistent = false;


//  CONFIG BÁSICA

global.cell = 48;
cell_size   = global.cell;
gap         = 32;

grid_w = 5;
grid_h = 5;


TILE_FLOOR  = 0;
TILE_WALL   = 1;
TILE_FREE   = 2;
TILE_MUD    = 3;
TILE_SPIKES = 4;
TILE_GOAL   = 5;
TILE_DEATH  = 6;
TILE_BACK   = 7;

// Mapeamento: tile_id -> sprite
tile_sprite = array_create(20, noone);
tile_sprite[TILE_FLOOR]  = spr_floor;
tile_sprite[TILE_WALL]   = noone;
tile_sprite[TILE_MUD]    = spr_mud;
tile_sprite[TILE_SPIKES] = spr_spikes;
tile_sprite[TILE_GOAL]   = spr_goal;
tile_sprite[TILE_BACK]   = spr_back;


terrain = ds_grid_create(grid_w, grid_h);
ds_grid_set_region(terrain, 0, 0, grid_w-1, grid_h-1, TILE_FLOOR);

// bordas parede
for (var gx = 0; gx < grid_w; gx++) {
    terrain[# gx, 0] = TILE_WALL;
    terrain[# gx, grid_h-1] = TILE_WALL;
}
for (var gy = 0; gy < grid_h; gy++) {
    terrain[# 0, gy] = TILE_WALL;
    terrain[# grid_w-1, gy] = TILE_WALL;
}


terrainA = terrain;

// cria B
terrainB = ds_grid_create(grid_w, grid_h);
ds_grid_set_region(terrainB, 0, 0, grid_w-1, grid_h-1, TILE_FLOOR);
for (var gx2 = 0; gx2 < grid_w; gx2++) {
    terrainB[# gx2, 0] = TILE_WALL;
    terrainB[# gx2, grid_h-1] = TILE_WALL;
}
for (var gy2 = 0; gy2 < grid_h; gy2++) {
    terrainB[# 0, gy2] = TILE_WALL;
    terrainB[# grid_w-1, gy2] = TILE_WALL;
}

// cria C (terceiro mundo)
terrainC = ds_grid_create(grid_w, grid_h);
ds_grid_set_region(terrainC, 0, 0, grid_w-1, grid_h-1, TILE_FLOOR);
for (var gx3 = 0; gx3 < grid_w; gx3++) {
    terrainC[# gx3, 0] = TILE_WALL;
    terrainC[# gx3, grid_h-1] = TILE_WALL;
}
for (var gy3 = 0; gy3 < grid_h; gy3++) {
    terrainC[# 0, gy3] = TILE_WALL;
    terrainC[# grid_w-1, gy3] = TILE_WALL;
}


var total_w = (grid_w * cell_size) * 3 + gap*2;
origin_y = room_height/2 - (grid_h * cell_size)/2;

originA_x = room_width/2 - total_w/2;
originB_x = originA_x + (grid_w * cell_size) + gap;
originC_x = originB_x + (grid_w * cell_size) + gap;


worldA = {
    grid_w: grid_w,
    grid_h: grid_h,
    cell_size: cell_size,
    offset_x: originA_x,
    offset_y: origin_y,
    terrain: terrainA
};

worldB = {
    grid_w: grid_w,
    grid_h: grid_h,
    cell_size: cell_size,
    offset_x: originB_x,
    offset_y: origin_y,
    terrain: terrainB
};

worldC = {
    grid_w: grid_w,
    grid_h: grid_h,
    cell_size: cell_size,
    offset_x: originC_x,
    offset_y: origin_y,
    terrain: terrainC
};


//  START/GOAL

startAx = 1; startAy = 1;
startBx = 3; startBy = 1;
startCx = 3; startCy = 3;

// goals separados 
goalAx = 3; goalAy = 2; terrainA[# goalAx, goalAy] = TILE_GOAL;
goalBx = 1; goalBy = 2; terrainB[# goalBx, goalBy] = TILE_GOAL;
goalCx = 2; goalCy = 3; terrainC[# goalCx, goalCy] = TILE_GOAL;

won = false;
lost = false;


//  PLAYERS 

actions_shared = 5;

// Evita duplicar players ao reiniciar room
with (obj_player) instance_destroy();

playerA = instance_create_layer(worldA.offset_x + cell_size*0.5, worldA.offset_y + cell_size*0.5, "Instances", obj_player);
playerB = instance_create_layer(worldB.offset_x + cell_size*0.5, worldB.offset_y + cell_size*0.5, "Instances", obj_player);
playerC = instance_create_layer(worldC.offset_x + cell_size*0.5, worldC.offset_y + cell_size*0.5, "Instances", obj_player);

playerA.world_id = 0;
playerB.world_id = 1;
playerC.world_id = 2;

playerA.gx = startAx; playerA.gy = startAy;
playerB.gx = startBx; playerB.gy = startBy;
playerC.gx = startCx; playerC.gy = startCy;

playerA.is_main = true;
playerB.is_main = false;
playerC.is_main = false;

playerA.image_blend = c_white;
playerB.image_blend = c_fuchsia;
playerC.image_blend = c_yellow;

playerA.mirror = playerB;
playerB.mirror = playerA;

// posiciona certinho
playerA.x = worldA.offset_x + playerA.gx*cell_size + cell_size*0.5;
playerA.y = worldA.offset_y + playerA.gy*cell_size + cell_size*0.5;

playerB.x = worldB.offset_x + playerB.gx*cell_size + cell_size*0.5;
playerB.y = worldB.offset_y + playerB.gy*cell_size + cell_size*0.5;

playerC.x = worldC.offset_x + playerC.gx*cell_size + cell_size*0.5;
playerC.y = worldC.offset_y + playerC.gy*cell_size + cell_size*0.5;

playerA.hp = 3;
playerB.hp = 3;
playerC.hp = 3;

// funções
function tile_action_cost(_tile) {
    switch (_tile) {
        case TILE_FREE: return 0;
        case TILE_MUD:  return 2;
        default:        return 1;
    }
}

function apply_tile_effect(_tile, _player) {
    if (_tile == TILE_SPIKES) _player.hp -= 1;
    if (_tile == TILE_DEATH)  _player.hp = 1;
    return true;
}

function get_world(_id) {
    if (_id == 0) return worldA;
    if (_id == 1) return worldB;
    return worldC;
}

function check_triple_goal_win()
{
    if (won || lost) return false;
    if (!instance_exists(playerA) || !instance_exists(playerB) || !instance_exists(playerC)) return false;

    var a_on = (worldA.terrain[# playerA.grid_x, playerA.grid_y] == TILE_GOAL);
    var b_on = (worldB.terrain[# playerB.grid_x, playerB.grid_y] == TILE_GOAL);
    var c_on = (worldC.terrain[# playerC.grid_x, playerC.grid_y] == TILE_GOAL);

    if (a_on && b_on && c_on)
    {
        won = true;
		audio_play_sound(snd_goal, 1, false);
        alarm[0] = room_speed;
        return true;
    }
    return false;
}

function is_all_on_goal()
{
    if (!instance_exists(playerA) || !instance_exists(playerB) || !instance_exists(playerC)) return false;

    return (worldA.terrain[# playerA.grid_x, playerA.grid_y] == TILE_GOAL)
        && (worldB.terrain[# playerB.grid_x, playerB.grid_y] == TILE_GOAL)
        && (worldC.terrain[# playerC.grid_x, playerC.grid_y] == TILE_GOAL);
}

function check_dual_goal_win()
{
   
    return check_triple_goal_win();
}

function is_both_on_goal()
{
    
    return is_all_on_goal();
}


flashA = 0;
flashB = 0;
flashC = 0;
flash_len = 10;

show_tutorial = false;


if (!variable_global_exists("bgm_id")) global.bgm_id = -1;

