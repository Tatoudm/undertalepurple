// enregistrer les commandes
up_key = keyboard_check_pressed(vk_up);
down_key = keyboard_check_pressed(vk_down);
accept_key = keyboard_check_pressed(vk_enter);

//store number of options in current menu
op_length = array_length(option[menu_level]);

// Bouger à travers le menu
pos += down_key - up_key;
if pos >= op_length {pos = 0};
if pos < 0 {pos = op_length-1};


//using the options
if accept_key {

switch(menu_level) {

// Pause Menu
	case 0:
switch(pos) {

//Lancer le Jeu
	case 0: room_goto_next(); break;
	// Entrer dans les options
	case 1: menu_level = 1; break;
	// Quitter le jeu
	case 3: game_end(); break;
	
	
	
}
break;

//Réglage
case 1:
switch(pos) {
	//taille de l'interface
	case 0:
	
	break;
	
	// Luminosité
	case 1: 
	
	break;
	
	// Contrôles
	case 2:
	
	break;
	
	// Back
	case 3:
	menu_level = 0;
	break;


}

}
}