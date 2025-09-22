// Los recursos de Script han cambiado para la v2.3.0 Consulta
// https://help.yoyogames.com/hc/en-us/articles/360005277377 para más información

// Función para reducir pureza manualmente
function reduce_purity(amount) {
    EarthsPurity -= amount;
    
    // Asegurar que no baje de 0
    if (EarthsPurity < 0) {
        EarthsPurity = 0;
    }
    
    // Mostrar mensaje de debug (opcional)
    show_debug_message("Pureza reducida en " + string(amount) + ". Pureza actual: " + string(EarthsPurity));
}

// Función para establecer pureza a un valor específico
function set_purity(amount) {
    EarthsPurity = clamp(amount, 0, 8000);
    
    // Mostrar mensaje de debug (opcional)
    show_debug_message("Pureza establecida a: " + string(EarthsPurity));
}

// Función para restaurar pureza
function restore_purity(amount) {
    EarthsPurity += amount;
    
    // Asegurar que no exceda el máximo
    if (EarthsPurity > 8000) {
        EarthsPurity = 8000;
    }
    
    // Mostrar mensaje de debug (opcional)
    show_debug_message("Pureza restaurada en " + string(amount) + ". Pureza actual: " + string(EarthsPurity));
}

// Función para obtener el porcentaje de pureza
function get_purity_percentage() {
    return EarthsPurity / 8000;
}

// Funciones para controlar el efecto de gas suave
function activate_gas_effect() {
    if (instance_exists(o_Game_Manager)) {
        o_Game_Manager.gas_effect_target = 1;
    }
}

function deactivate_gas_effect() {
    if (instance_exists(o_Game_Manager)) {
        o_Game_Manager.gas_effect_target = 0;
    }
}

function set_gas_effect_intensity(intensity) {
    if (instance_exists(o_Game_Manager)) {
        o_Game_Manager.gas_effect_target = clamp(intensity, 0, 1);
    }
}
