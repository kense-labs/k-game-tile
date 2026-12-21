namespace game_tile_core;

import std;

inline fn count_solid(cells: const i64[:]) -> i64 {
    var n: i64 = 0;
    for i in 0..cells.len {
        if cells[i] > 0 { n += 1; }
    }
    return n;
}
