const std = @import("std");
const common = @import("common");
const input = @embedFile("input.txt");

const size = size_blk: {
    var res: usize = 0;
    while (input[res] != '\n') {
        res += 1;
    }
    break :size_blk res;
};
const line_len = size + 1;

fn count_part1(base_x: usize, base_y: usize) u32 {
    var count: u32 = 0;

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

    return count;
}

fn count_part2(base_x: usize, base_y: usize) u32 {
    var count: u32 = 0;

    for (1..size - @max(base_x, base_y)) |bound| {
        for (0..bound) |offset| {
            count += 1;

            blk: {
                var buf: [size * line_len]u8 = undefined;
                for (0..size) |y| {
                    for (0..size) |x| {
                        buf[x + y * line_len] = '.';
                    }
                    buf[size + y * line_len] = '\n';
                }
                for ([4][2]usize{
                    .{ base_x + offset, base_y },
                    .{ base_x + bound, base_y + offset },
                    .{ base_x, base_y + (bound - offset) },
                    .{ base_x + (bound - offset), base_y + bound },
                }) |pos| {
                    const x = pos[0];
                    const y = pos[1];
                    if (input[x + y * line_len] != '#') {
                        count -= 1;
                        break :blk;
                    }
                    if (buf[x + y * line_len] == '.') {
                        buf[x + y * line_len] = '1';
                    } else {
                        buf[x + y * line_len] += 1;
                    }
                }
                std.log.debug("\n{s}", .{buf});
            }
        }
    }

    return count;
}

pub fn main(init: std.process.Init) !void {
    if (input.len < size * line_len) {
        std.log.err("input.txt must be a square!\n", .{});
        std.process.exit(1);
    }

    const allocator = init.arena.allocator();
    const part = common.get_part(allocator, init.minimal.args);

    var count: u32 = 0;

    std.log.debug("line_len: {d}, size: {d}", .{ line_len, size });

    for (0..size - 1) |base_x| {
        for (0..size - 1) |base_y| {
            switch (part) {
                .Part1 => count += count_part1(base_x, base_y),
                .Part2 => count += count_part2(base_x, base_y),
            }
        }
    }

    std.log.info("Found {d} squares.", .{count});
}
