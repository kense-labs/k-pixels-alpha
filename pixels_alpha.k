namespace pixels_alpha;

import std;
import .internal.pixels_alpha_core;

struct BlendInput {
    src_c:         i64  = 0,
    src_a:         i64  = 255,
    dst_c:         i64  = 0,
    dst_a:         i64  = 255,
    premultiplied: bool = true,
}

struct BlendOutput {
    ok:    bool = false,
    rc:    i64  = 0,
    out_c: i64  = 0,
    out_a: i64  = 0,
}

inline fn alpha_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "channel_out_of_range"; }
    if rc == 2 { return "premultiplied_color_exceeds_alpha"; }
    return "unknown_error";
}

inline fn blend_over(req: BlendInput&) -> BlendOutput {
    if req.src_c < 0 || req.src_c > 255 || req.src_a < 0 || req.src_a > 255 || req.dst_c < 0 || req.dst_c > 255 || req.dst_a < 0 || req.dst_a > 255 {
        return BlendOutput { ok: false, rc: 1, .. };
    }
    if req.premultiplied && (req.src_c > req.src_a || req.dst_c > req.dst_a) {
        return BlendOutput { ok: false, rc: 2, .. };
    }
    let oa = pixels_alpha_core::out_alpha(req.src_a, req.dst_a);
    var oc: i64 = 0;
    if req.premultiplied {
        oc = pixels_alpha_core::blend_premul(req.src_c, req.src_a, req.dst_c, req.dst_a);
    } else {
        let psc = (req.src_c * req.src_a + 127) / 255;
        let pdc = (req.dst_c * req.dst_a + 127) / 255;
        let poc = pixels_alpha_core::blend_premul(psc, req.src_a, pdc, req.dst_a);
        oc = if oa == 0 { 0 } else { min(255, (poc * 255 + oa / 2) / oa) };
    }
    return BlendOutput { ok: true, rc: 0, out_c: min(255, oc), out_a: min(255, oa) };
}
