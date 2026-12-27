cell = 16;
data = 0;
tile_array = 0;
cell_w = room_width div cell;
cell_h = room_height div cell;
grid = ds_grid_create(cell_w,cell_h);
ds_grid_clear(grid,0);
var _lay_id = layer_get_id("Terrain");
var _map_id = layer_tilemap_get_id(_lay_id);

for(var _x = 0; _x < cell_w; _x++){
    for(var _y = 0; _y < cell_h; _y++){
        var _id = grid[# _x,_y];
        _id = 0;
        if(_y == 4){
            _id = 1;
        } else if(_y > 4){
        	_id = 2;
        }
        tilemap_set(_map_id,_id,_x,_y);
    }
}
