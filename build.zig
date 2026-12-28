const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const mod = b.addModule("common", .{
        .root_source_file = b.path("common/root.zig"),
        .target = target,
    });

    const puzzles = [_][]const u8{
        "day1",
        "day2",
        "day3",
    };

    inline for (puzzles) |puzzle| {
        const exe = b.addExecutable(.{
            .name = puzzle,
            .root_module = b.createModule(.{
                .root_source_file = b.path("puzzles/" ++ puzzle ++ "/main.zig"),
                .target = target,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "common", .module = mod },
                },
            }),
        });
        b.installArtifact(exe);

        const run_step = b.step("run-" ++ puzzle, "Run " ++ puzzle);
        const run_cmd = b.addRunArtifact(exe);
        run_step.dependOn(&run_cmd.step);
        run_cmd.step.dependOn(b.getInstallStep());
        run_cmd.addPassthruArgs();
    }
}
