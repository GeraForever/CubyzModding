const std = @import("std");

const vec = @import("vec.zig");
const Vec3d = vec.Vec3d;

pub const User = enum(u32) {
    _,

    extern "cubyz" fn user_get_name(user: u32, ptr: ?[*]u8, len: usize) usize;

    pub fn name(self: User, allocator: std.mem.Allocator) ![]const u8 {
        const len = user_get_name(@intFromEnum(self), null, 0);
        const data = try allocator.alloc(u8, len);
        _ = user_get_name(@intFromEnum(self), data.ptr, data.len);
        return data;
    }

    extern "cubyz" fn user_get_position(user: u32, x: *f64, y: *f64, z: *f64) void;

    pub fn position(self: User) Vec3d {
        var pos: [3]f64 = undefined;
        user_get_position(@intFromEnum(self), &pos[0], &pos[1], &pos[2]);
        return @as(Vec3d, pos);
    }

    extern "cubyz" fn user_teleport(user: u32, x: f64, y: f64, z: f64) void;

    pub fn teleport(self: User, pos: Vec3d) void {
        user_teleport(@intFromEnum(self), pos[0], pos[1], pos[2]);
    }

    extern "cubyz" fn user_send_message(user: u32, ptr: [*]const u8, len: usize) void;

    pub fn sendMessage(self: User, message: []const u8) void {
        user_send_message(@intFromEnum(self), message.ptr, message.len);
    }
};

extern "cubyz" fn send_message(ptr: [*]const u8, len: usize) void;

pub fn sendMessage(message: []const u8) void {
    send_message(message.ptr, message.len);
}