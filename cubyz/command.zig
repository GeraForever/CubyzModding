const std = @import("std");

const callback = @import("callback.zig");

const cubyz = @import("cubyz.zig");

const User = @import("server.zig").User;

extern "cubyz" fn register_command(
    name_ptr: [*]const u8,
    name_len: usize,
    desc_ptr: [*]const u8,
    desc_len: usize,
    usage_ptr: [*]const u8,
    usage_len: usize,
    perm_ptr: [*]const u8,
    perm_len: usize,
    callback_ptr: *const fn(u32, [*]const u8, usize, ?*anyopaque) callconv(.{ .wasm_mvp = .{} }) void,
    callback_data: *anyopaque,
) void;

pub const Source = union (enum) {
    user: User,
    server: void,

    extern "cubyz" fn server_log(ptr: [*]const u8, len: usize) void;
    pub fn sendMessage(self: Source, message: []const u8) void {
        switch (self) {
            .user => |u| u.sendMessage(message),
            .server => server_log(message.ptr, message.len),
        }
    }
};

const Callback = *const fn(source: Source, message: []const u8, data: ?*anyopaque) void;
const CommandData = struct {
    callback: Callback,
    data: ?*anyopaque
};

export fn commandCallback(source: u32, ptr: [*]const u8, len: usize, data: ?*anyopaque) void {
    const commandData = @as(*CommandData, @alignCast(@ptrCast(data)));
    commandData.callback(if (source == 0) .server else .{.user = @enumFromInt(source - 1)}, ptr[0..len], commandData.data);
}

pub fn registerCommand(name: []const u8, desc: []const u8, usage: []const u8, perm: []const u8, exec: Callback, data: ?*anyopaque) void {
    const commandData = cubyz.allocator.create(CommandData) catch @panic("Failed to register command");
    commandData.* = .{.callback = exec, .data = data};
    register_command(
        name.ptr, name.len,
        desc.ptr, desc.len,
        usage.ptr, usage.len,
        perm.ptr, perm.len,
        &commandCallback,
        commandData,
    );
}