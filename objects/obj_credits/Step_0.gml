/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


/// obj_credits - Step

// sair com ENTER/ESPAÇO/ESC
if (can_exit)
{
    if (keyboard_check_pressed(vk_enter) ||
        keyboard_check_pressed(vk_space) ||
        keyboard_check_pressed(vk_escape))
    {
        // usa transição se existir
        if (instance_exists(obj_transition))
        {
            var tr = instance_find(obj_transition, 0);
            with (tr)
            {
                target_room = other.loop_to_room;
                label = "";
                state = "fade_out";
                alpha = 0;
                active = true;
            }
        }
        else
        {
            room_goto(loop_to_room);
        }

        instance_destroy();
        exit;
    }
}

// rola pra cima
y -= speed;

// quando terminar (passou tudo), volta sozinho
var total_h = array_length(credits) * line_gap + top_padding;
if (y < -total_h)
{
    if (instance_exists(obj_transition))
    {
        var tr2 = instance_create_layer(0, 0, "Instances", obj_transition);
        with (tr2)
        {
            target_room = other.loop_to_room;
            label = "";
            state = "fade_out";
            alpha = 0;
            active = true;
        }
    }
    else
    {
        room_goto(loop_to_room);
    }

    instance_destroy();
}



