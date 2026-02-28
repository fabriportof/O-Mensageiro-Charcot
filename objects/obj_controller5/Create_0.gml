/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

persistent = false;


global.cell = 48;      
cell_size   = global.cell;
gap         = 32;

grid_w = 8;
grid_h = 8;



TILE_FLOOR  = 0;
TILE_WALL   = 1;
TILE_FREE   = 2;
TILE_MUD    = 3;
TILE_SPIKES = 4;
TILE_GOAL = 5;
TILE_DEATH = 6;
TILE_BACK = 7;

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

// CUSTOMIZAR O MUNDO A (terrain)
terrain[# 2, 1] = TILE_MUD;
terrain[# 3, 1] = TILE_MUD;
terrain[# 2, 2] = TILE_MUD;
terrain[# 4, 4] = TILE_MUD;
terrain[# 5, 4] = TILE_MUD;
terrain[# 3, 4] = TILE_BACK;
terrain[# 5, 6] = TILE_BACK;
terrain[# 3, 3] = TILE_WALL;
terrain[# 3, 2] = TILE_SPIKES;
terrain[# 4, 2] = TILE_SPIKES;
terrain[# 5, 4] = TILE_SPIKES;



// cria B 
terrainB = ds_grid_create(grid_w, grid_h);
ds_grid_set_region(terrainB, 0, 0, grid_w-1, grid_h-1, TILE_FLOOR);

//  bordas parede no B também
for (var gx2 = 0; gx2 < grid_w; gx2++) {
    terrainB[# gx2, 0] = TILE_WALL;
    terrainB[# gx2, grid_h-1] = TILE_WALL;
}
for (var gy2 = 0; gy2 < grid_h; gy2++) {
    terrainB[# 0, gy2] = TILE_WALL;
    terrainB[# grid_w-1, gy2] = TILE_WALL;
}

// CUSTOMIZAR O MUNDO B
terrainB[# 3, 5] = TILE_MUD;
terrainB[# 2, 5] = TILE_MUD;
//terrainB[# 2, 4] = TILE_WALL;
//terrainB[# 4, 4] = TILE_WALL;
terrainB[# 1, 3] = TILE_SPIKES;
terrainB[# 4, 5] = TILE_SPIKES;
terrainB[# 4, 2] = TILE_SPIKES;
terrainB[# 3, 2] = TILE_SPIKES;
terrainB[# 2, 3] = TILE_BACK;
terrainB[# 3, 4] = TILE_MUD;
terrainB[# 4, 5] = TILE_MUD;
terrainB[# 1, 4] = TILE_SPIKES;
terrainB[# 6, 3] = TILE_BACK;



var total_w = (grid_w * cell_size) * 2 + gap;
origin_y = room_height/2 - (grid_h * cell_size)/2;

originA_x = room_width/2 - total_w/2;
originB_x = originA_x + (grid_w * cell_size) + gap;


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


startAx = 1; startAy = 5;
startBx = 4; startBy = 3;


goalAx = 5; goalAy = 5;
terrainA[# goalAx, goalAy] = TILE_GOAL;

goalBx = 1; goalBy = 3;
terrainB[# goalBx, goalBy] = TILE_GOAL;

won = false;
lost = false;



actions_shared = 16; // o total de ações do turno/level (único)


// Evita duplicar players ao reiniciar room
with (obj_player) instance_destroy();


playerA = instance_create_layer(worldA.offset_x + cell_size*0.5, worldA.offset_y + cell_size*0.5, "Instances", obj_player);
playerB = instance_create_layer(worldB.offset_x + cell_size*0.5, worldB.offset_y + cell_size*0.5, "Instances", obj_player);

playerA.world_id = 0;
playerB.world_id = 1;

playerA.gx = startAx; playerA.gy = startAy;
playerB.gx = startBx; playerB.gy = startBy;

playerA.is_main = true;
playerB.is_main = false;

playerA.image_blend = c_white;   // normal
playerB.image_blend = c_fuchsia;    // alter-ego 

playerA.mirror = playerB;
playerB.mirror = playerA;

// posiciona certinho
playerA.x = worldA.offset_x + playerA.gx*cell_size + cell_size*0.5;
playerA.y = worldA.offset_y + playerA.gy*cell_size + cell_size*0.5;

playerB.x = worldB.offset_x + playerB.gx*cell_size + cell_size*0.5;
playerB.y = worldB.offset_y + playerB.gy*cell_size + cell_size*0.5;

playerA.hp = 3;  // vida do mundo A
playerB.hp = 3;  // vida do mundo B 


function tile_action_cost(_tile) {
    switch (_tile) {
        case TILE_FREE: return 0;
        case TILE_MUD:  return 2;
        default:        return 1;
    }
}

function apply_tile_effect(_tile, _player) {
    if (_tile == TILE_SPIKES) _player.hp -= 1;
	if (_tile == TILE_DEATH) _player.hp = 1;
    return true;
}


function get_world(_id) {
    return (_id == 0) ? worldA : worldB;
}

function check_dual_goal_win()
{
    if (won || lost) return false;
    if (!instance_exists(playerA) || !instance_exists(playerB)) return false;

    var wA = get_world(0);
    var wB = get_world(1);

    var a_on_goal = (wA.terrain[# playerA.grid_x, playerA.grid_y] == TILE_GOAL);
    var b_on_goal = (wB.terrain[# playerB.grid_x, playerB.grid_y] == TILE_GOAL);

    if (a_on_goal && b_on_goal)
    {
        won = true;
		audio_play_sound(snd_goal, 1, false);
        alarm[0] = room_speed; 
        return true;
    }

    return false;
}


function is_both_on_goal()
{
    if (!instance_exists(playerA) || !instance_exists(playerB)) return false;

    var wA = get_world(0);
    var wB = get_world(1);

    return (wA.terrain[# playerA.grid_x, playerA.grid_y] == TILE_GOAL)
        && (wB.terrain[# playerB.grid_x, playerB.grid_y] == TILE_GOAL);
}


flashA = 0; // frames restantes do flash no Mundo A
flashB = 0; // frames restantes do flash no Mundo B
flash_len = 10; // duração (10 frames ~ 0.16s a 60fps)