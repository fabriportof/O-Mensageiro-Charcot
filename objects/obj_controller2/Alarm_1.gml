/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

// Perdi/ Muaaa
//room_restart();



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
    target_room = rm_fase2;
	
	label = "TENTE NOVAMENTE";
	label_sub = ""; // opcional, ex: "Entre Dois Mundos"
	
	
    state = "fade_out";
    alpha = 0;
    active = true;
}




