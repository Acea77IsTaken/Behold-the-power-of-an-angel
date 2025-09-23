if(image_alpha < 100)
{
	image_alpha = image_alpha + 0.01;	
}

c_playerMov()
	
switch (act)
{
	case "act1":
		c_swordAndShield()
		c_Bow()
	break;
}

if (knockback_timer > 0) {
    x += knockback_x;
    y += knockback_y;
    knockback_timer -= 1;
}
