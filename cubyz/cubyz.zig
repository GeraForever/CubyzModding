const std = @import("std");

pub const server = @import("server.zig");
pub const command = @import("command.zig");
pub const assets = @import("assets.zig");
pub const block = @import("block.zig");
pub const world = @import("world.zig");
pub const ui = @import("ui.zig");
pub const vec = @import("vec.zig");

pub var allocator: std.mem.Allocator = undefined;
pub var io: std.Io = undefined;

pub fn main(init: std.process.Init) void {
    allocator = init.gpa;
    io = init.io;
}

fn alloc(len: usize) callconv(.{ .wasm_mvp = .{} }) ?[*]u8 {
    const slice = allocator.alloc(u8, len) catch return null;
    return slice.ptr;
}

fn free(ptr: [*]u8, len: usize) callconv(.{ .wasm_mvp = .{} }) void {
    allocator.free(ptr[0..len]);
}

comptime {
    @export(&alloc, .{ .name = "alloc", .linkage = .weak });
    @export(&free, .{ .name = "free", .linkage = .weak });
}

extern "cubyz" fn require_module(ptr: [*]const u8, len: usize) bool;

pub fn requireModule(name: []const u8) bool {
    return require_module(name.ptr, name.len);
}