
if (!hit)
{
	if(hp-other.dmg > 0){
	hp -= other.dmg
	hit = 1;
	image_blend = c_red;
	
	layer_set_visible("static_on_hit",true);


	alarm[11] = 15;
	}else
	{
		instance_destroy()
	}
}
