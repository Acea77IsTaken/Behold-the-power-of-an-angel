/// @description Inserte aquí la descripción
// Puede escribir su código en este editor


player = instance_nearest(x, y, o_uriel);
dist = point_distance(x, y, player.x, player.y);
dir_to_player = point_direction(x, y, player.x, player.y);

desired_speed = 0;

if (dist < 120) {
        
    direction = dir_to_player + 179;
    desired_speed = 3;
} 
else if (dist > 150) {
    // si esta lejos, inteta acercas
    direction = dir_to_player;
    desired_speed = 3;
} 
else {
    // Zona "óptima" → desacelerar suavemente
    desired_speed = 0;
}

// --- Suavizado ---
speed = lerp(speed, desired_speed, 0.05);  // 0.05 controla aceleración/desaceleración