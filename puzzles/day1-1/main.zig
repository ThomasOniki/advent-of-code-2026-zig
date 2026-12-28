const std = @import("std");
const common = @import("common");

pub fn main(init: std.process.Init) void {
    _ = init;
    const input = @embedFile("input.txt");
    std.debug.print("input: {s}\n", .{input});
    common.hello();
}
