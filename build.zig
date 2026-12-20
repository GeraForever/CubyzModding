const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.resolveTargetQuery(.{
        .cpu_arch = .wasm32,
        .os_tag = .wasi,
        .cpu_model = .{ .explicit = &std.Target.wasm.cpu.bleeding_edge },
        .cpu_features_add = .empty,
    });
    const optimize = b.standardOptimizeOption(.{});
    
    const cubyz = b.addLibrary(.{
        .name = "cubyz",
        .root_module = b.createModule(.{
            .root_source_file = b.path("cubyz/cubyz.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{},
        }),
    });

    const lib = b.addExecutable(.{
        .name = "Modding",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "cubyz", .module = cubyz.root_module },
            },
        }),
    });
    lib.wasi_exec_model = .reactor;
    lib.export_table = true;
    lib.rdynamic = true;
    lib.entry = .disabled;

    b.installArtifact(lib);

    const other_lib = b.addExecutable(.{
        .name = "othermod",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/othermod.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "cubyz", .module = cubyz.root_module },
            },
        }),
    });
    other_lib.wasi_exec_model = .reactor;
    other_lib.export_table = true;
    other_lib.rdynamic = true;
    other_lib.entry = .disabled;

    b.installArtifact(other_lib);
}
