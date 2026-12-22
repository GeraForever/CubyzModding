const ui = @import("../ui.zig");

const vec = @import("../vec.zig");
const Vec2f = vec.Vec2f;

const Alignment = enum(u8) {
    left = 0,
    center = 1,
    right = 2,
};

extern "cubyz" fn label_init(pos: [*]f32, maxWidth: f32, ptr: [*]const u8, len: usize, alignment: Alignment) ui.Component;

pub fn init(pos: Vec2f, maxWidth: f32, text: []const u8, alignment: Alignment) ui.Component {
    var pos_array: [2]f32 = pos;
    return label_init(&pos_array, maxWidth, text.ptr, text.len, alignment);
}