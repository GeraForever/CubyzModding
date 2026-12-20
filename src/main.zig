const std = @import("std");
const cubyz = @import("cubyz");
const vec = cubyz.vec;
const Vec3d = vec.Vec3d;

pub const main = cubyz.main;

export fn on_load_assets() void {
    if (!cubyz.requireModule("othermod")) return;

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
        .texture = "cubyz:iron_block",
        .texture_top = "cubyz:mud",
    }, .{ .whitespace = false }, &out.writer) catch {};

    cubyz.assets.loadAsset("blocks/custom.zig.zon", out.written());
}

export fn on_register_commands() void {
    cubyz.command.registerCommand(
        "hello",
        "repeats what you say",
        "/hello <text>",
        "/command/hello",
        &helloCommand,
        null
    );

    cubyz.command.registerCommand(
        "up",
        "moves you up n blocks",
        "/up <distance>",
        "/command/up",
        &upCommand,
        null
    );
}

fn helloCommand(source: cubyz.command.Source, data: []const u8, _: ?*anyopaque) void {
    const name = switch (source) {
        .user => |u| u.name(cubyz.allocator) catch unreachable,
        .server => cubyz.allocator.dupe(u8, "server") catch unreachable,
    };
    const msg = cubyz.allocator.print("Hello from {s}§#ffffff: '{s}'", .{name, data}) catch unreachable;
    defer cubyz.allocator.free(data);
    cubyz.server.sendMessage(msg);
}

fn upCommand(source: cubyz.command.Source, data: []const u8, _: ?*anyopaque) void {
    if (source == .server) {
        source.sendMessage("#ff0000Command cannot be run without a user");
        return;
    }
    const distance = std.fmt.parseInt(u32, data, 0) catch {
        source.sendMessage("#ff0000Illegal distance, expected number.");
        return;
    };
    const pos = source.user.position();
    const newPosition = pos + Vec3d{0, 0, @floatFromInt(distance)};
    source.user.teleport(newPosition);
}