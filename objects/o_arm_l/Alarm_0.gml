/// @description idle to charge
// Puede escribir su código en este editor


if (o_uriel.x < room_width/2){
state = "charging";

alarm[1] = room_speed;
}else
{
	alarm[0] = irandom_range(room_speed*3,room_speed*15)
}
