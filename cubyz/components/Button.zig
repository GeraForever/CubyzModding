const ui = @import("../ui.zig");

const vec = @import("../vec.zig");
const Vec2f = vec.Vec2f;

const Button = @This();

component: ui.Component,

extern "cubyz" fn button_init(
    pos: [*]f32, maxWidth: f32, ptr: [*]const u8, len: usize,
    callback: *const fn(?*anyopaque) callconv(.c) void, data: ?*anyopaque,
    disabled: bool, hideBackground: bool,
    border: f32
) ui.Component;

extern "cubyz" fn button_inner_label(button: ui.Component) ui.Component;

pub const Options = struct {
    callback: *const fn(?*anyopaque) callconv(.c) void,
    data: ?*anyopaque = null,
    disabled: bool = false,
    hideBackground: bool = false,
    border: f32 = 4,
};

pub fn initText(pos: Vec2f, maxWidth: f32, text: []const u8, opts: Options) Button {
    var pos_array: [2]f32 = pos;
    return .{
        .component = button_init(&pos_array, maxWidth, text.ptr, text.len, opts.callback, opts.data, opts.disabled, opts.hideBackground, opts.border),
    };
}

pub fn innerLabel(self: Button) ui.Label {
    return .{
        .component = button_inner_label(self.component),
    };
}