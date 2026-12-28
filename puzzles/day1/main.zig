const std = @import("std");
const common = @import("common");

pub fn main(init: std.process.Init) !void {
    const input = @embedFile("input.txt");
    const allocator = init.arena.allocator();

    var map = std.hash_map.AutoHashMap(u32, u32).init(allocator);
    defer map.deinit();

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

    const part = common.get_part(allocator, init.minimal.args);

    if (part == .Part2) {
        for (&top3) |*pair| {
            pair.count = 0xFFFFFFFF;
        }
    }

    var iter = map.iterator();
    while (iter.next()) |kv| {
        const id = kv.key_ptr.*;
        const count = kv.value_ptr.*;

        for (top3, 0..) |pair, i| {
            if (part == .Part1 and pair.count > count) {
                continue;
            }
            if (part == .Part2 and pair.count < count) {
                continue;
            }
            @memmove(top3[i + 1 ..], top3[i..2]);
            top3[i].id = id;
            top3[i].count = count;
            break;
        }
    }

    for (top3, 0..) |top, i| {
        std.debug.print("[{d}] = {d} x {d}\n", .{ i, top.id, top.count });
    }
    std.debug.print("multiplied IDs: {d}\n", .{top3[0].id * top3[1].id * top3[2].id});
}
