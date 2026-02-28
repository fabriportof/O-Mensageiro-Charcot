// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações

/// @func try_move_in_world(p, dx, dy, world)
/// @desc Tenta mover o player p em um mundo (grid) respeitando paredes/terreno.
/// @param p        instance id do player
/// @param dx, dy   -1/0/1
/// @param world    struct com grid_w, grid_h, terrain, etc.

function try_move_in_world(p, dx, dy, world)
{
    var nx = p.gx + dx;
    var ny = p.gy + dy;

    // limites da grid
    if (nx < 0 || nx >= world.grid_w || ny < 0 || ny >= world.grid_h) {
        return false;
    }

    // checar parede/terreno bloqueante
    // Ajuste de acordo com como você guarda o terreno:
    // Ex: world.terrain[# nx, ny] == TERRAIN_WALL
    if (world.terrain[# nx, ny] == TERRAIN_WALL) {
        return false;
    }

    // Se tiver outras regras (lava, água, custo de HP etc.), aplique aqui

    // move
    p.gx = nx;
    p.gy = ny;
    p.x  = world.offset_x + p.gx * world.cell_size + world.cell_size * 0.5;
    p.y  = world.offset_y + p.gy * world.cell_size + world.cell_size * 0.5;

    return true;
}