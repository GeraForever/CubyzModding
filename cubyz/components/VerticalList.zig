const ui = @import("../ui.zig");

const vec = @import("../vec.zig");
const Vec2f = vec.Vec2f;

const VerticalList = @This();

component: ui.Component,

extern "cubyz" fn vertical_list_init(pos: [*]f32, maxHeight: f32, padding: f32) ui.Component;
extern "cubyz" fn vertical_list_add(list: ui.Component, child: ui.Component) void;
extern "cubyz" fn vertical_list_set(list: ui.Component, idx: usize, child: ui.Component) void;
extern "cubyz" fn vertical_list_get(list: ui.Component, idx: usize) ui.Component;
extern "cubyz" fn vertical_list_finish(list: ui.Component, alignment: ui.Alignment) void;

pub fn init(pos: Vec2f, maxHeight: f32, padding: f32) VerticalList {
    var pos_array: [2]f32 = pos;
    return .{
        .component = vertical_list_init(&pos_array, maxHeight, padding)
    };
}

pub fn add(self: VerticalList, other: ui.Component) void {
    vertical_list_add(self.component, other);
}

pub fn set(self: VerticalList, idx: usize, other: ui.Component) void {
    vertical_list_set(self.component, idx, other);
}

pub fn get(self: VerticalList, idx: usize) ui.Component {
    return vertical_list_get(self.component, idx);
}

pub fn finish(self: VerticalList, alignment: ui.Alignment) void {
    vertical_list_finish(self.component, alignment);
}