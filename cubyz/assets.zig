extern "cubyz" fn load_asset(
    path_ptr: [*]const u8,
    path_len: usize,
    ptr: [*]const u8,
    len: usize,
) void;

pub fn loadAsset(path: []const u8, data: []const u8) void {
    load_asset(path.ptr, path.len, data.ptr, data.len);
}