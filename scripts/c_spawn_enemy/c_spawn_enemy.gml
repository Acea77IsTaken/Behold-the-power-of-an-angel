// Los recursos de Script han cambiado para la v2.3.0 Consulta
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para más información
function c_spawn_enemy(argument0, argument1) //possition, enemy type
{
	position = argument0;
	enemy = argument1;
	
	instance_create_layer(position,y - 50, "obj",enemy);
}