const std = @import("std");
const cubyz = @import("cubyz");
const vec = cubyz.vec;
const Vec3d = vec.Vec3d;
const Vec3i = vec.Vec3i;
const Vec2f = vec.Vec2f;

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
        .onInteract = .{
            .type = .open_window,
            .name = "modding:custom_window"
        },
    }, .{ .whitespace = false }, &out.writer) catch {};

    cubyz.assets.loadAsset("blocks/custom.zig.zon", out.written());
}

export fn on_register_windows() void {
    cubyz.ui.registerWindow(
        .{
            .id = "modding:custom_window",
            .contentSize = vec.Vec2f{64*8, 64*4},
            .closeIfMouseIsGrabbed = true,
        },
        customWindowOpen,
        customWindowClose,
    );
}

const WinData = struct {
    count: u32 = 0,
    label: cubyz.ui.Label = undefined,
    id: cubyz.ui.WindowId = undefined
};

export fn updateButtonText(data: ?*anyopaque) void {
    const window_data: *WinData = @alignCast(@ptrCast(data.?));
    window_data.count += 1;

    const new_text = cubyz.allocator.print("Counter: {d}", .{window_data.count}) catch unreachable;

    window_data.label.updateText(new_text);
}

fn customWindowOpen(id: cubyz.ui.WindowId) void {
    const data = cubyz.allocator.create(WinData) catch unreachable;
    data.* = .{
        .count = 0,
        .id = id,
    };

    id.setData(data);

    const padding: f32 = 8;

    const list = cubyz.ui.VerticalList.init(.{padding, 16 + padding}, 256, 8);

    list.add(cubyz.ui.Button.initText(.{0, 0}, 256, "Press me to count", .{
        .callback = updateButtonText,
        .data = data
    }).component);

    const label = cubyz.ui.Label.init(.{0, 0}, 256, "Counter: 0", .center);
    list.add(label.component);

    data.label = label;

    list.finish(.center);

    id.setRoot(list.component);
    id.setContentSize(id.getRoot().?.pos() + id.getRoot().?.size() + Vec2f{padding, padding});
    cubyz.ui.updateWindowPositions();
}

fn customWindowClose(id: cubyz.ui.WindowId) void {
    id.getRoot().?.deinit();

    const window_data: *WinData = @ptrCast(@alignCast(id.getData().?));
    cubyz.allocator.destroy(window_data);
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
        \\/up <distance>
        \\/up <distance> <block>
        ,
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
    var splitter = std.mem.splitScalar(u8, data, ' ');
    const distance = std.fmt.parseInt(i32, splitter.next() orelse {
        source.sendMessage("#ff0000Distance parameter missing");
        return;
    }, 0) catch {
        source.sendMessage("#ff0000Illegal distance, expected number");
        return;
    };
    const block = cubyz.block.getBlock(if (splitter.next()) |id| id else "cubyz:glass/white") catch {
        source.sendMessage("#ff0000Invalid block id");
        return;
    };
    const pos = source.user.position();
    const newPosition = pos + Vec3d{0, 0, @floatFromInt(distance)};
    source.user.teleport(newPosition);
    cubyz.world.setBlock(@floor(newPosition - Vec3d {0, 0, 1}), block);
}