if (!hit)
{
	if(hp-other.dmg > 0){
	hp -= other.dmg
	hit = 1;
	image_index = s_boss_1_hit
	
	alarm[11] = 30;
	
	speed = -speed*4
	}else
	{
		instance_destroy()
	}
}