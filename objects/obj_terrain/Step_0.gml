if(keyboard_check_pressed(ord("R"))) room_restart();
var lay_id = layer_get_id("Terrain");
var map_id = layer_tilemap_get_id(lay_id);

var _mx = tilemap_get_cell_x_at_pixel(map_id,mouse_x,mouse_y);
var _my = tilemap_get_cell_y_at_pixel(map_id,mouse_x,mouse_y);

if(mouse_check_button_pressed(mb_left)){
    grid[# _mx,_my] = 0;
    tilemap_set(map_id,0,_mx,_my);
}

if(mouse_check_button_pressed(mb_right)){
    grid[# _mx,_my] = 1;
    tilemap_set(map_id,1,_mx,_my);
}