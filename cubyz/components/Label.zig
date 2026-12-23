const ui = @import("../ui.zig");

const vec = @import("../vec.zig");
const Vec2f = vec.Vec2f;

const Label = @This();

component: ui.Component,

const Alignment = enum(u8) {
    left = 0,
    center = 1,
    right = 2,
};

extern "cubyz" fn label_init(pos: [*]f32, maxWidth: f32, ptr: [*]const u8, len: usize, alignment: Alignment) ui.Component;
extern "cubyz" fn label_update_text(label: ui.Component, ptr: [*]const u8, len: usize) void;

pub fn init(pos: Vec2f, maxWidth: f32, text: []const u8, alignment: Alignment) Label {
    var pos_array: [2]f32 = pos;
    return .{
        .component = label_init(&pos_array, maxWidth, text.ptr, text.len, alignment)
    };
}

pub fn updateText(self: Label, text: []const u8) void {
    label_update_text(self.component, text.ptr, text.len);
}