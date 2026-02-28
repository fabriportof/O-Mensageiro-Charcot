/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor


// Venci! Ebaaa
//room_goto(rm_fase2);


/// obj_controller - Alarm[0] (vitória) exemplo
var tr;
if (!instance_exists(obj_transition))
{
    tr = instance_create_layer(0, 0, "Instances", obj_transition);
}
else
{
    tr = instance_find(obj_transition, 0);
}

// configura e dispara
with (tr)
{
    target_room = rm_inicio;
	
	label = "TO BE CONTINUED...";
	label_sub = ""; // opcional, ex: "Entre Dois Mundos"
	
	
    state = "fade_out";
    alpha = 0;
    active = true;
}


