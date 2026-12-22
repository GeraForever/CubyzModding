const std = @import("std");

pub const Block = packed struct(u32) {
    type: u16,
    data: u16
};

pub const BlockError = error {
    InvalidId
};

extern "cubyz" fn block_get_block(ptr: [*]const u8, len: usize) u32;

pub fn getBlock(id: []const u8) BlockError!Block {
    const res = block_get_block(id.ptr, id.len);
    if (res == std.math.maxInt(u32)) {
        return BlockError.InvalidId;
    }
    return @fromBackingInt(res);
}