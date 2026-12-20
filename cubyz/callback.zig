const std = @import("std");

pub fn registerCallback(comptime callback: anytype) []const u8 {
    const Holder = struct {
        const anchor = callback;
    };
    const name = std.fmt.comptimePrint("callback_{s}", .{@typeName(Holder)});
    @export(&callback, .{ .name = name });
    return name;
}