import std;
import pixels_alpha from "..";

fn main() {
    var b = pixels_alpha::BlendInput { src_c: 100, src_a: 255, dst_c: 50, dst_a: 255, premultiplied: true };
    let r = pixels_alpha::blend_over(b);
    assert(r.ok && r.rc == 0 && r.out_c == 100 && r.out_a == 255);

    var bad = pixels_alpha::BlendInput { src_c: 200, src_a: 100, dst_c: 50, dst_a: 255, premultiplied: true };
    let e = pixels_alpha::blend_over(bad);
    assert(!e.ok && e.rc == 2);
    assert(pixels_alpha::alpha_diagnostic(e.rc) == "premultiplied_color_exceeds_alpha");

    var st = pixels_alpha::BlendInput { src_c: 200, src_a: 0, dst_c: 80, dst_a: 255, premultiplied: false };
    let r2 = pixels_alpha::blend_over(st);
    assert(r2.ok && r2.out_c == 80 && r2.out_a == 255);
    assert(pixels_alpha::alpha_diagnostic(0) == "ok");
    assert(pixels_alpha::alpha_diagnostic(1) == "channel_out_of_range");
    assert(pixels_alpha::alpha_diagnostic(2) == "premultiplied_color_exceeds_alpha");
    assert(pixels_alpha::alpha_diagnostic(99) == "unknown_error");
    var cov_s_1 = pixels_alpha::BlendInput { src_c: -1, src_a: 255, dst_c: 50, dst_a: 255, premultiplied: true };
    let cov_r_1 = pixels_alpha::blend_over(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
