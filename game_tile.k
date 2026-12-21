namespace game_tile;

import std;
import .internal.game_tile_core;

struct TileMapInfo {
    ok:          bool = false,
    rc:          i64  = 0,
    width:       i64  = 0,
    height:      i64  = 0,
    solid_tiles: i64  = 0,
}

inline fn tile_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_map_dimensions"; }
    if rc == 2 { return "tile_id_out_of_tileset"; }
    return "unknown_error";
}

inline fn read_map(cells: const i64[:], width: i64, height: i64, tileset_size: i64) -> TileMapInfo {
    if width <= 0 || height <= 0 || tileset_size <= 0 || cells.len != width * height {
        return TileMapInfo { ok: false, rc: 1, .. };
    }
    for i in 0..cells.len {
        if cells[i] < 0 || cells[i] >= tileset_size {
            return TileMapInfo { ok: false, rc: 2, .. };
        }
    }
    return TileMapInfo { ok: true, rc: 0, width: width, height: height, solid_tiles: game_tile_core::count_solid(cells) };
}
