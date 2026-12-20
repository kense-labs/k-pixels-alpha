import std;
import pixels_alpha from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let scs: i64[2] = [80, 180];
    let sas: i64[2] = [100, 255];
    for sci in 0..2 {
        for sai in 0..2 {
            for pm in 0..2 {
                for rng in 0..2 {
                    let sc = scs[sci];
                    let sa = sas[sai];
                    let dc: i64 = if rng == 0 { 50 } else { 300 };
                    var inp = pixels_alpha::BlendInput { src_c: sc, src_a: sa, dst_c: dc, dst_a: 255, premultiplied: pm == 1 };
                    let res = pixels_alpha::blend_over(inp);
                    let exp = (rng == 0) && (pm == 0 || sc <= sa);
                    let post = if exp {
                        res.rc == 0 && res.out_a >= sa && res.out_c <= 255 && (pm == 0 || res.out_c <= res.out_a)
                    } else {
                        res.rc > 0 && res.out_a == 0
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
