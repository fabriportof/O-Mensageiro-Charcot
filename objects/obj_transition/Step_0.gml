/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


if (!instance_exists(obj_transition)) instance_create_layer(0, 0, "Instances", obj_transition);


/// obj_transition - Step
if (!active) exit;

if (state == "fade_out")
{
    alpha += speed;
    if (alpha >= 1)
    {
        alpha = 1;

        // troca de room quando estiver 100% preto
        if (target_room != noone) room_goto(target_room);

        // após trocar, começa a clarear
        state = "fade_in";
    }
}
else if (state == "fade_in")
{
    alpha -= speed;
    if (alpha <= 0)
    {
        alpha = 0;
        active = false;

        // acabou a transição: destrói (ou pode ficar vivo “idle”)
        instance_destroy();
    }
}



