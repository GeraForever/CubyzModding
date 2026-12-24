const std = @import("std");

const cubyz = @import("cubyz.zig");
const vec = @import("vec.zig");
const Vec2f = vec.Vec2f;

pub const Button = @import("components/Button.zig");
pub const Label = @import("components/Label.zig");
pub const VerticalList = @import("components/VerticalList.zig");

pub const Alignment = enum(u8) {
    left = 0,
    center = 1,
    right = 2,
};

pub const Component = enum(u32) {
    _,

    extern "cubyz" fn component_deinit(id: u32) void;
    extern "cubyz" fn component_get_pos(id: u32, pos: [*]f32) void;
    extern "cubyz" fn component_get_size(id: u32, size: [*]f32) void;

    pub fn deinit(self: Component) void {
        component_deinit(@backingInt(self));
    }

    pub fn pos(self: Component) Vec2f {
        var res: [2]f32 = undefined;
        component_get_pos(@backingInt(self), &res);
        return res;
    }

    pub fn size(self: Component) Vec2f {
        var res: [2]f32 = undefined;
        component_get_size(@backingInt(self), &res);
        return res;
    }
};

pub const WindowId = enum(u32) {
    _,

    extern "cubyz" fn window_set_root(id: u32, component: u32) void;
    extern "cubyz" fn window_get_root(id: u32, component: *u32) void;

    extern "cubyz" fn window_set_title_bar(id: u32, component: u32) void;
    extern "cubyz" fn window_get_title_bar(id: u32, component: *u32) void;

    extern "cubyz" fn window_set_pos(id: u32, pos: *const Vec2f) void;
    extern "cubyz" fn window_get_pos(id: u32, pos: *Vec2f) void;

    extern "cubyz" fn window_set_size(id: u32, size: *const Vec2f) void;
    extern "cubyz" fn window_get_size(id: u32, size: *Vec2f) void;

    extern "cubyz" fn window_set_content_size(id: u32, size: *const Vec2f) void;
    extern "cubyz" fn window_get_content_size(id: u32, size: *Vec2f) void;

    extern "cubyz" fn window_set_scale(id: u32, scale: f32) void;
    extern "cubyz" fn window_get_scale(id: u32) f32;

    extern "cubyz" fn window_set_spacing(id: u32, spacing: f32) void;
    extern "cubyz" fn window_get_spacing(id: u32) f32;

    extern "cubyz" fn window_set_id(id: u32, ptr: [*]const u8, len: usize) void;
    extern "cubyz" fn window_get_id(id: u32, ptr: [*]u8, capacity: usize) u32;

    extern "cubyz" fn window_set_data(id: u32, data: ?*anyopaque) void;
    extern "cubyz" fn window_get_data(id: u32) ?*anyopaque;

    extern "cubyz" fn window_set_show_title_bar(id: u32, value: bool) void;
    extern "cubyz" fn window_get_show_title_bar(id: u32) bool;

    extern "cubyz" fn window_set_has_background(id: u32, value: bool) void;
    extern "cubyz" fn window_get_has_background(id: u32) bool;

    extern "cubyz" fn window_set_hide_if_mouse_grabbed(id: u32, value: bool) void;
    extern "cubyz" fn window_get_hide_if_mouse_grabbed(id: u32) bool;

    extern "cubyz" fn window_set_close_if_mouse_grabbed(id: u32, value: bool) void;
    extern "cubyz" fn window_get_close_if_mouse_grabbed(id: u32) bool;

    extern "cubyz" fn window_set_closeable(id: u32, value: bool) void;
    extern "cubyz" fn window_get_closeable(id: u32) bool;

    extern "cubyz" fn window_set_is_hud(id: u32, value: bool) void;
    extern "cubyz" fn window_get_is_hud(id: u32) bool;

    extern "cubyz" fn window_set_relative_position(
        id: u32,
        axis: u32,
        tag: u32,
        reference: u32,
        ratio: f32,
        self_attachment: u32,
        other_attachment: u32,
    ) void;

    extern "cubyz" fn window_get_relative_position(
        id: u32,
        axis: u32,
        tag: *u32,
        reference: *u32,
        ratio: *f32,
        self_attachment: *u32,
        other_attachment: *u32,
    ) void;

    pub fn setRoot(self: WindowId, root: ?Component) void {
        window_set_root(
            @intFromEnum(self),
            if (root) |r| @intFromEnum(r) else 0
        );
    }

    pub fn getRoot(self: WindowId) ?Component {
        var component: u32 = 0;
        window_get_root(@intFromEnum(self), &component);
        if (component == 0) return null;
        return @enumFromInt(component);
    }

    pub fn setTitleBar(self: WindowId, root: ?Component) void {
        window_set_title_bar(
            @intFromEnum(self),
            if (root) |r| @intFromEnum(r) else 0
        );
    }

    pub fn getTitleBar(self: WindowId) ?Component {
        var component: u32 = 0;
        window_get_title_bar(@intFromEnum(self), &component);
        if (component == 0) return null;
        return @enumFromInt(component);
    }

    pub fn setPos(self: WindowId, pos: Vec2f) void {
        window_set_pos(@intFromEnum(self), &pos);
    }

    pub fn getPos(self: WindowId) Vec2f {
        var result: Vec2f = undefined;
        window_get_pos(@intFromEnum(self), &result);
        return result;
    }

    pub fn setSize(self: WindowId, size: Vec2f) void {
        window_set_size(@intFromEnum(self), &size);
    }

    pub fn getSize(self: WindowId) Vec2f {
        var result: Vec2f = undefined;
        window_get_size(@intFromEnum(self), &result);
        return result;
    }

    pub fn setContentSize(self: WindowId, size: Vec2f) void {
        window_set_content_size(@intFromEnum(self), &size);
    }

    pub fn getContentSize(self: WindowId) Vec2f {
        var result: Vec2f = undefined;
        window_get_content_size(@intFromEnum(self), &result);
        return result;
    }

    pub fn setScale(self: WindowId, scale: f32) void {
        window_set_scale(@intFromEnum(self), scale);
    }

    pub fn getScale(self: WindowId) f32 {
        return window_get_scale(@intFromEnum(self));
    }

    pub fn setSpacing(self: WindowId, spacing: f32) void {
        window_set_spacing(@intFromEnum(self), spacing);
    }

    pub fn getSpacing(self: WindowId) f32 {
        return window_get_spacing(@intFromEnum(self));
    }

    pub fn setId(self: WindowId, value: []const u8) void {
        window_set_id(@intFromEnum(self), value.ptr, @intCast(value.len));
    }

    pub fn getId(self: WindowId, allocator: std.mem.Allocator) ![]u8 {
        const len = window_get_id(@intFromEnum(self), null, 0);
        const data = try allocator.alloc(u8, len);
        _ = window_get_id(@intFromEnum(self), data.ptr, data.len);
        return data;
    }

    pub fn setData(self: WindowId, data: ?*anyopaque) void {
        window_set_data(@intFromEnum(self), data);
    }

    pub fn getData(self: WindowId) ?*anyopaque {
        return window_get_data(@intFromEnum(self));
    }

    pub fn setShowTitleBar(self: WindowId, value: bool) void {
        window_set_show_title_bar(@intFromEnum(self), value);
    }

    pub fn getShowTitleBar(self: WindowId) bool {
        return window_get_show_title_bar(@intFromEnum(self));
    }

    pub fn setHasBackground(self: WindowId, value: bool) void {
        window_set_has_background(@intFromEnum(self), value);
    }

    pub fn getHasBackground(self: WindowId) bool {
        return window_get_has_background(@intFromEnum(self));
    }

    pub fn setHideIfMouseIsGrabbed(self: WindowId, value: bool) void {
        window_set_hide_if_mouse_grabbed(@intFromEnum(self), value);
    }

    pub fn getHideIfMouseIsGrabbed(self: WindowId) bool {
        return window_get_hide_if_mouse_grabbed(@intFromEnum(self));
    }

    pub fn setCloseIfMouseIsGrabbed(self: WindowId, value: bool) void {
        window_set_close_if_mouse_grabbed(@intFromEnum(self), value);
    }

    pub fn getCloseIfMouseIsGrabbed(self: WindowId) bool {
        return window_get_close_if_mouse_grabbed(@intFromEnum(self));
    }

    pub fn setCloseable(self: WindowId, value: bool) void {
        window_set_closeable(@intFromEnum(self), value);
    }

    pub fn getCloseable(self: WindowId) bool {
        return window_get_closeable(@intFromEnum(self));
    }

    pub fn setIsHud(self: WindowId, value: bool) void {
        window_set_is_hud(@intFromEnum(self), value);
    }

    pub fn getIsHud(self: WindowId) bool {
        return window_get_is_hud(@intFromEnum(self));
    }

    pub fn setRelativePosition(self: WindowId, axis: u32, position: WindowInfo.RelativePosition) void {
        const tag: u32 = switch (position) {
            .ratio => 0,
            .attachedToFrame => 1,
            .relativeToWindow => 2,
            .attachedToWindow => 3,
        };

        var reference: u32 = 0;
        var ratio: f32 = 0;
        var self_attachment: u32 = 0;
        var other_attachment: u32 = 0;

        switch (position) {
            .ratio => |r| ratio = r,
            .attachedToFrame => |p| {
                self_attachment = @intFromEnum(p.selfAttachmentPoint);
                other_attachment = @intFromEnum(p.otherAttachmentPoint);
            },
            .relativeToWindow => |p| {
                reference = @intFromEnum(p.reference);
                ratio = p.ratio;
            },
            .attachedToWindow => |p| {
                reference = @intFromEnum(p.reference);
                self_attachment = @intFromEnum(p.selfAttachmentPoint);
                other_attachment = @intFromEnum(p.otherAttachmentPoint);
            },
        }

        window_set_relative_position(
            @intFromEnum(self),
            axis,
            tag,
            reference,
            ratio,
            self_attachment,
            other_attachment,
        );
    }

    pub fn relativePosition(
        self: WindowId,
        axis: u32,
    ) WindowInfo.RelativePosition {
        var tag: u32 = 0;
        var reference: u32 = 0;
        var ratio: f32 = 0;
        var self_attachment: u32 = 0;
        var other_attachment: u32 = 0;

        window_get_relative_position(
            @intFromEnum(self),
            axis,
            &tag,
            &reference,
            &ratio,
            &self_attachment,
            &other_attachment,
        );

        return switch (tag) {
            0 => .{ .ratio = ratio },
            1 => .{ .attachedToFrame = .{
                .selfAttachmentPoint = @enumFromInt(self_attachment),
                .otherAttachmentPoint = @enumFromInt(other_attachment),
            } },
            2 => .{ .relativeToWindow = .{
                .reference = @enumFromInt(reference),
                .ratio = ratio,
            } },
            3 => .{ .attachedToWindow = .{
                .reference = @enumFromInt(reference),
                .selfAttachmentPoint = @enumFromInt(self_attachment),
                .otherAttachmentPoint = @enumFromInt(other_attachment),
            } },
            else => unreachable,
        };
    }
};

pub const WindowInfo = struct {
    pub const AttachmentPoint = enum(u8) {
        lower = 0,
        middle = 1,
        upper = 2,
    };

    pub const RelativePosition = union(enum) {
        ratio: f32,
        attachedToFrame: struct {
            selfAttachmentPoint: AttachmentPoint,
            otherAttachmentPoint: AttachmentPoint,
        },
        relativeToWindow: struct {
            reference: WindowId,
            ratio: f32,
        },
        attachedToWindow: struct {
            reference: WindowId,
            selfAttachmentPoint: AttachmentPoint,
            otherAttachmentPoint: AttachmentPoint,
        },
    };

    pos: Vec2f = undefined,
    size: Vec2f = undefined,
    contentSize: Vec2f,
    scale: f32 = 1,
    spacing: f32 = 0,
    relativePosition: [2]RelativePosition = .{.{.ratio = 0.5}, .{.ratio = 0.5}},
    id: []const u8,
    rootComponent: ?Component = null,
    titleBar: ?Component = null,
    showTitleBar: bool = true,
    hasBackground: bool = true,
    hideIfMouseIsGrabbed: bool = true,
    closeIfMouseIsGrabbed: bool = false,
    closeable: bool = true,
    isHud: bool = false,
};

const WindowCallback = *const fn(id: WindowId) void;
const WindowCallbackData = struct {
    callback: WindowCallback,
    id: WindowId,
};

export fn windowCallback(data: ?*anyopaque) void {
    const windowData = @as(*WindowCallbackData, @alignCast(@ptrCast(data)));
    windowData.callback(windowData.id);
}

extern "cubyz" fn register_window(
    openFn: *const fn(?*anyopaque) callconv(.c) void,
    data: *WindowCallbackData,
    closeFn: *const fn(?*anyopaque) callconv(.c) void,
    data: *WindowCallbackData,
    ptr: [*]const u8,
    len: usize,
) WindowId;

pub fn registerWindow(win: WindowInfo, openFn: WindowCallback, closeFn: WindowCallback) void {
    const openData = cubyz.allocator.create(WindowCallbackData) catch @panic("Failed to register command");
    openData.* = .{.callback = openFn, .id = undefined};
    const closeData = cubyz.allocator.create(WindowCallbackData) catch @panic("Failed to register command");
    closeData.* = .{.callback = closeFn, .id = undefined};

    const id = register_window(&windowCallback, openData, &windowCallback, closeData, win.id.ptr, win.id.len);
    openData.id = id;
    closeData.id = id;

    id.setPos(win.pos);
    id.setSize(win.size);
    id.setContentSize(win.contentSize);

    id.setScale(win.scale);
    id.setSpacing(win.spacing);

    id.setRoot(win.rootComponent);
    id.setTitleBar(win.titleBar);

    id.setShowTitleBar(win.showTitleBar);
    id.setHasBackground(win.hasBackground);
    id.setHideIfMouseIsGrabbed(win.hideIfMouseIsGrabbed);
    id.setCloseIfMouseIsGrabbed(win.closeIfMouseIsGrabbed);
    id.setCloseable(win.closeable);
    id.setIsHud(win.isHud);

    id.setRelativePosition(0, win.relativePosition[0]);
    id.setRelativePosition(1, win.relativePosition[1]);
}

extern "cubyz" fn update_window_positions() void;

pub fn updateWindowPositions() void {
    update_window_positions();
}