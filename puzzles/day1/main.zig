const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();

    const args = try init.minimal.args.toSlice(allocator);
    const is_part1 = args.len == 2 and std.mem.eql(u8, args[1], "part1");
    const is_part2 = args.len == 2 and std.mem.eql(u8, args[1], "part2");

    if (!(is_part1 or is_part2)) {
        print("Usage: day1 part1|part2", .{});
        std.process.exit(1);
    }

    const input = @embedFile("input.txt");

    var map = std.hash_map.AutoHashMap(u32, u32).init(allocator);

    var line_start: usize = 0;
    for (input, 0..) |chr, chr_idx| {
        if (chr != '\n') {
            continue;
        }
        const line = input[line_start..chr_idx];
        line_start = chr_idx + 1;

        const id = try std.fmt.parseInt(u32, line, 10);

        const map_pair = try map.getOrPut(id);
        if (!map_pair.found_existing) {
            map_pair.value_ptr.* = 0;
        }
        map_pair.value_ptr.* += 1;
    }

    const Pair = struct {
        id: u32,
        count: u32,
    };
    var top3 = [3]Pair{
        .{ .id = undefined, .count = 0 },
        .{ .id = undefined, .count = 0 },
        .{ .id = undefined, .count = 0 },
    };

    if (is_part2) {
        for (&top3) |*pair| {
            pair.count = 0xFFFFFFFF;
        }
    }

    var iter = map.iterator();
    while (iter.next()) |kv| {
        const id = kv.key_ptr.*;
        const count = kv.value_ptr.*;

        for (top3, 0..) |pair, i| {
            if (is_part1 and pair.count > count) {
                continue;
            }
            if (is_part2 and pair.count < count) {
                continue;
            }
            @memmove(top3[i + 1 ..], top3[i..2]);
            top3[i].id = id;
            top3[i].count = count;
            break;
        }
    }

    for (top3, 0..) |top, i| {
        print("[{d}] = {d} x {d}\n", .{ i, top.id, top.count });
    }
    print("multiplied IDs: {d}\n", .{top3[0].id * top3[1].id * top3[2].id});
}
