/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

/// DRAW: duas grids lado a lado (worldA e worldB)

draw_set_alpha(1);
draw_set_color(c_white);

// função local pra desenhar um mundo
function draw_world(_world)
{
    var cw = _world.cell_size;

    for (var gy = 0; gy < _world.grid_h; gy++)
    {
        for (var gx = 0; gx < _world.grid_w; gx++)
        {
            var tile = _world.terrain[# gx, gy];

            var px = _world.offset_x + gx * cw;
            var py = _world.offset_y + gy * cw;

            // tenta desenhar sprite do tile (se existir)
            var spr = noone;
            if (is_array(tile_sprite) && tile >= 0 && tile < array_length(tile_sprite))
                spr = tile_sprite[tile];

            if (spr != noone)
            {
                // sprite no tamanho da célula
                var sx = cw / sprite_get_width(spr);
                var sy = cw / sprite_get_height(spr);
                draw_sprite_ext(spr, 0, px, py, sx, sy, 0, c_white, 1);
            }
            else
            {
                // fallback por cor (caso não tenha sprite)
                switch (tile)
                {
                    case TILE_WALL:   draw_set_color(c_dkgray);  break;
                    case TILE_FLOOR:  draw_set_color(c_gray);    break;
                    case TILE_FREE:   draw_set_color(c_white);   break;
                    case TILE_MUD:    draw_set_color(c_fuchsia); break;
                    case TILE_SPIKES: draw_set_color(c_red);     break;
                    case TILE_GOAL:   draw_set_color(c_lime);    break;
                    case TILE_BACK:   draw_set_color(c_blue);    break;
                    default:          draw_set_color(c_black);   break;
                }

                draw_rectangle(px, py, px + cw, py + cw, false);
                draw_set_color(c_white);
            }

            // contorno (grid) por cima
            draw_set_color(c_black);
            draw_rectangle(px, py, px + cw, py + cw, true);
            draw_set_color(c_white);
        }
    }
}

// desenha A e B
draw_world(worldA);
draw_world(worldB);

// (opcional) títulos "Mundo A" e "Mundo B"
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_color(c_white);

draw_set_font(fnt_titulo_mundo);
//draw_text(worldA.offset_x + (worldA.grid_w * worldA.cell_size) * 0.5, worldA.offset_y - 6, "DENTRO");
//draw_text(worldB.offset_x + (worldB.grid_w * worldB.cell_size) * 0.5, worldB.offset_y - 6, "FORA");
draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

// =============================
// FLASH BRANCO (overlay)
// =============================
function draw_world_flash(_world, _t, _len)
{
    if (_t <= 0) return;

    var a = 0.7 * (_t / _len);

    var x1 = _world.offset_x;
    var y1 = _world.offset_y;
    var x2 = _world.offset_x + _world.grid_w * _world.cell_size;
    var y2 = _world.offset_y + _world.grid_h * _world.cell_size;

    draw_set_alpha(a);
    draw_set_color(c_white);
    draw_rectangle(x1, y1, x2, y2, false);

    draw_set_alpha(1);
    draw_set_color(c_white);
}

draw_world_flash(worldA, flashA, flash_len);
draw_world_flash(worldB, flashB, flash_len);




/*
/// DRAW: duas grids lado a lado (worldA e worldB)

draw_set_alpha(1);
draw_set_color(c_white);

// função local pra desenhar um mundo
function draw_world(_world)
{
    var cw = _world.cell_size;

    for (var gy = 0; gy < _world.grid_h; gy++)
    {
        for (var gx = 0; gx < _world.grid_w; gx++)
        {
            var tile = _world.terrain[# gx, gy];

            // Escolhe cor por tile (simples e claro pra gamejam)
            switch (tile)
            {
                case TILE_WALL:   draw_set_color(c_dkgray); break;
                case TILE_FLOOR:  draw_set_color(c_gray);   break;
                case TILE_FREE:   draw_set_color(c_white);  break;
                case TILE_MUD:    draw_set_color(c_fuchsia);  break;
                case TILE_SPIKES: draw_set_color(c_red);    break;
				case TILE_GOAL: draw_set_color(c_lime); break;
				case TILE_BACK: draw_set_color(c_blue); break;
                default:          draw_set_color(c_black);  break;
            }

            var px = _world.offset_x + gx * cw;
            var py = _world.offset_y + gy * cw;

            // célula preenchida
            draw_rectangle(px, py, px + cw, py + cw, false);

            // contorno (grid)
            draw_set_color(c_black);
            draw_rectangle(px, py, px + cw, py + cw, true);
        }
    }
}

// desenha A e B
draw_world(worldA);
draw_world(worldB);

// (opcional) títulos "Mundo A" e "Mundo B"
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_color(c_white);

draw_text(worldA.offset_x + (worldA.grid_w * worldA.cell_size) * 0.5, worldA.offset_y - 6, "MUNDO A");
draw_text(worldB.offset_x + (worldB.grid_w * worldB.cell_size) * 0.5, worldB.offset_y - 6, "MUNDO B");

draw_set_halign(fa_left);
draw_set_valign(fa_top);

// =============================
// FLASH BRANCO (overlay)
// =============================
function draw_world_flash(_world, _t, _len)
{
    if (_t <= 0) return;

    // alpha decresce de 0.7 -> 0
    var a = 0.7 * (_t / _len);

    var x1 = _world.offset_x;
    var y1 = _world.offset_y;
    var x2 = _world.offset_x + _world.grid_w * _world.cell_size;
    var y2 = _world.offset_y + _world.grid_h * _world.cell_size;

    draw_set_alpha(a);
    draw_set_color(c_white);
    draw_rectangle(x1, y1, x2, y2, false);

    draw_set_alpha(1);
    draw_set_color(c_white);
}

draw_world_flash(worldA, flashA, flash_len);
draw_world_flash(worldB, flashB, flash_len);




/*
//Debug
draw_set_color(c_yellow);
draw_text(10, 10, "A existe? " + string(instance_exists(playerA)));
draw_text(10, 26, "B existe? " + string(instance_exists(playerB)));

if (instance_exists(playerA)) draw_text(10, 42, "A x/y: " + string(playerA.x) + " / " + string(playerA.y));
if (instance_exists(playerB)) draw_text(10, 58, "B x/y: " + string(playerB.x) + " / " + string(playerB.y));




draw_set_color(c_yellow);
draw_text(10, 74, "A pending? " + string(playerA.has_pending_move) + " dx/dy " + string(playerA.pending_dx) + "," + string(playerA.pending_dy));
draw_text(10, 90, "B pending? " + string(playerB.has_pending_move) + " dx/dy " + string(playerB.pending_dx) + "," + string(playerB.pending_dy));
draw_text(10, 106, "A moving? " + string(playerA.is_moving) + " B moving? " + string(playerB.is_moving));
draw_text(10, 122, "actions/hp A: " + string(playerA.actions) + "/" + string(playerA.hp));
*/