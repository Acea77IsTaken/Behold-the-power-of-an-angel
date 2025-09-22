
if (!hit)
{
	if(hp-other.dmg > 0){
	hp -= other.dmg
	hit = 1;
	image_blend = c_red;
	
	alarm[11] = 5;
	}else
	{
		instance_destroy()
	}
}
