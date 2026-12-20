import std;
import game_tile from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let good: i64[4] = [0, 1, 2, 0];
    let edge: i64[4] = [0, 4, 2, 0];
    let ws:   i64[2] = [2, 3];
    for ki in 0..2 {
        for wi in 0..2 {
            for ts in 0..2 {
                let w = ws[wi];
                let tsz: i64 = if ts == 1 { 4 } else { 0 };
                let res = if ki == 0 {
                    game_tile::read_map(good[..], w, 2, tsz)
                } else {
                    game_tile::read_map(edge[..], w, 2, tsz)
                };
                let exp = (w == 2) && (tsz == 4) && (ki == 0);
                let post = if exp {
                    res.rc == 0 && res.solid_tiles == 2
                } else {
                    res.rc > 0 && res.solid_tiles == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
