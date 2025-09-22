/// @description Inserte aquí la descripción
// Puede escribir su código en este editor

// Las variables speed y dmg se establecen desde el script del arco
// Si no se establecen, usar valores por defecto
if (!variable_instance_exists(id, "speed")) {
	speed = 10;
}
if (!variable_instance_exists(id, "dmg")) {
	dmg = 20;
}