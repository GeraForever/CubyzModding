const Block = @import("block.zig").Block;

const vec = @import("vec.zig");
const Vec3i = vec.Vec3i;

extern "cubyz" fn world_set_block(x: i32, y: i32, z: i32, block: u32) void;

pub fn setBlock(pos: Vec3i, block: Block) void {
    world_set_block(pos[0], pos[1], pos[2], @backingInt(block));
}