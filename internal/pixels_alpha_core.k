namespace pixels_alpha_core;

import std;

inline fn blend_premul(sc: i64, sa: i64, dc: i64, da: i64) -> i64 {
    return sc + (dc * (255 - sa) + 127) / 255;
}

inline fn out_alpha(sa: i64, da: i64) -> i64 {
    return sa + (da * (255 - sa) + 127) / 255;
}
