// Os recursos de script mudaram para a v2.3.0; veja
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para obter mais informações
function go_to_start()
{
    var w = ctl.get_world(world_id);

    if (world_id == 0) { grid_x = ctl.startAx; grid_y = ctl.startAy; }
    else              { grid_x = ctl.startBx; grid_y = ctl.startBy; }

    x = w.offset_x + grid_x * global.cell;
    y = w.offset_y + grid_y * global.cell;
    target_x = x;
    target_y = y;
    is_moving = false;
}