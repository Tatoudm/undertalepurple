width = 128;
height = 80;

op_border = 8;
op_space = 16;

pos = 0;
menu_level = 0;

// Menu principal
option[0, 0] = "Lancer le jeu";
option[0, 1] = "Options";
option[0, 2] = "Effacer";
option[0, 3] = "Quitter le jeu";

// Menu d'options
option[1, 0] = "Taille de l'inter.";
option[1, 1] = "Luminosite";
option[1, 2] = "Controles";
option[1, 3] = "Retour";

// Nombre d'options du menu actuel
op_length = array_length(option[menu_level]);

// Centrer le menu dans la room
x = round((room_width - width) / 2);
y = round((room_height - height) / 2);



