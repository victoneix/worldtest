cell = 16;
tile_array = 0;
cell_w = room_width div cell;
cell_h = room_height div cell;
grid = ds_grid_create(cell_w,cell_h);
ds_grid_clear(grid,0);

var _noise = new FastNoiseLite();
_noise.SetNoiseType(FastNoiseLite.NoiseType.OpenSimplex2);
_noise.SetFrequency(0.064);
_noise.SetSeed(irandom(999999999));

var _lay_id = layer_get_id("Terrain");
var _map_id = layer_tilemap_get_id(_lay_id);
var _height = 24;

for(var _x = 0; _x < cell_w; _x++){
    var _n = _noise.GetNoise(_x,0);
    var _h = _height + (_n * 8);
    for(var _y = _h; _y < cell_h; _y++){
        
        if(_y < _h + 9){
            tilemap_set(_map_id,3,_x,_y);
        } else{
            tilemap_set(_map_id,4,_x,_y);
        }
        
        if(_noise.GetNoise(_x,_y) > -0.25){
            if(_y < _h + 9){
                tilemap_set(_map_id,1,_x,_y);
            } else{
            	tilemap_set(_map_id,2,_x,_y);
            }
        }
    }
}
