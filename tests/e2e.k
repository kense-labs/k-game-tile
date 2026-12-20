import std;
import game_tile from "..";

fn main() {
    let m: i64[4] = [0, 1, 2, 0];
    let r = game_tile::read_map(m[..], 2, 2, 4);
    assert(r.ok && r.solid_tiles == 2);

    let bad: i64[4] = [0, 4, 1, 0];
    let e = game_tile::read_map(bad[..], 2, 2, 4);
    assert(!e.ok && e.rc == 2);
    assert(game_tile::tile_diagnostic(e.rc) == "tile_id_out_of_tileset");
    assert(game_tile::tile_diagnostic(0) == "ok");
    assert(game_tile::tile_diagnostic(1) == "invalid_map_dimensions");
    assert(game_tile::tile_diagnostic(2) == "tile_id_out_of_tileset");
    assert(game_tile::tile_diagnostic(99) == "unknown_error");
    let cov_r_1 = game_tile::read_map(m[..], 0, 2, 4);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
