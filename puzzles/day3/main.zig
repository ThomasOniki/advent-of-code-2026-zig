const std = @import("std");

pub fn main() !void {
    const input = @embedFile("input.txt");

    var line_len: usize = 0;
    while (input[line_len] != '\n') {
        line_len += 1;
    }
    const size = line_len;
    line_len += 1;
    if (input.len < line_len * size) {
        std.log.err("input.txt must be a square!\n", .{});
        std.process.exit(1);
    }

    var count: u32 = 0;

    std.log.debug("line_len: {d}, size: {d}", .{ line_len, size });

    for (0..size - 1) |base_x| {
        for (0..size - 1) |base_y| {
            for (1..size - @max(base_x, base_y)) |offset| {
                count += 1;

                blk: {
                    for ([2]usize{ base_x, base_x + offset }) |x| {
                        for ([2]usize{ base_y, base_y + offset }) |y| {
                            if (input[x + y * line_len] != '#') {
                                count -= 1;
                                break :blk;
                            }
                        }
                    }
                }
            }
        }
    }

    std.log.info("Found {d} squares.", .{count});
}
