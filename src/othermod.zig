const std = @import("std");
const cubyz = @import("cubyz");

pub const main = cubyz.main;

export fn on_load_assets() void {
    var out: std.Io.Writer.Allocating = .init(cubyz.allocator);
    defer out.deinit();

    std.zon.stringify.serialize(.{
        .tags = .{.mineable},
        .blockHealth = 50,
        .blockResistance = 7,
        .drops = .{
            .{ .items = .{.auto} },
        },
        .rotation = "cubyz:stairs",
        .model = "cubyz:cube",
        .texture = "cubyz:mud",
        .texture_top = "cubyz:iron_block",
    }, .{ .whitespace = false }, &out.writer) catch {};

    cubyz.assets.loadAsset("blocks/custom_evil.zig.zon", out.written());
}

export fn on_register_commands() void {
    cubyz.command.registerCommand(
        "bye",
        "evilly repeats what you say",
        "/bye <text>",
        "/command/bye",
        &byeCommand,
        null
    );
}

fn byeCommand(source: cubyz.command.Source, data: []const u8, _: ?*anyopaque) void {
    const name = switch (source) {
        .user => |u| u.name(cubyz.allocator) catch unreachable,
        .server => cubyz.allocator.dupe(u8, "server") catch unreachable,
    };
    const msg = cubyz.allocator.print("Bye from {s}§#ffffff: '{s}'", .{name, data}) catch unreachable;
    defer cubyz.allocator.free(data);
    cubyz.server.sendMessage(msg);
}