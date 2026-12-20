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
    print("E2E OK");
}
