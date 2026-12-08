 if room != target_rm
{
    global.warp_x = target_x;
    global.warp_y = target_y;
    global.warp_active = true;
    global.warp_face = Obj_player.face; 

   
    room_goto(target_rm);

    image_index = image_number - 1;
    image_speed = -1;


}


<<<<<<< HEAD


=======
>>>>>>> b6465c0ea058f6d4324d5aec2b64293b8e5b92fd
