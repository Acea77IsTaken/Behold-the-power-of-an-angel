
// Activar efecto de gas suave
layer_set_visible("cegado",1);
layer_set_visible("cegado_color",1);

// Programar desactivación del efecto
o_uriel.alarm[3] = room_speed*2;

instance_destroy()