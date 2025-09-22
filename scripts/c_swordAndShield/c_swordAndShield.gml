// Los recursos de Script han cambiado para la v2.3.0 Consulta
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para más información
function c_swordAndShield(){

if (keyboard_check(ord("K")) and canAttack)
{
		instance_create_layer(x,y-(sprite_height/2)-30,"att",o_sword_att)
		alarm[0] = swordCooldown;
		canAttack = false;
}

if (keyboard_check(ord("L")) and canAttack)
{
	instance_create_layer(x,y-sprite_height/2, "att",o_parry)
	alarm[0] = swordCooldown;
		canAttack = false;
}
}