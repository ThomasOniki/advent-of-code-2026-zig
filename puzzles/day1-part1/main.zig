const std = @import("std");
const print = std.debug.print;

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();

    const input = @embedFile("input.txt");

    const Pair = struct {
        id: u32,
        count: u32,
    };

    var top3 = [3]Pair{
        .{ .id = undefined, .count = 0 },
        .{ .id = undefined, .count = 0 },
        .{ .id = undefined, .count = 0 },
    };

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
        const count = map_pair.value_ptr.*;

        var top_index: usize = 3;
        while (top_index > 0) {
            top_index -= 1;
            if (top3[top_index].id == id) {
                break;
            }
            if (top3[top_index].count >= count) {
                continue;
            }

            print("id: {d}\n", .{id});
            print("count: {d}\n", .{count});

            if (top_index > 0) {
                var cascade_end: usize = 0;
                for (0..top_index) |i| {
                    if (top3[i].id == id) {
                        cascade_end = i;
                    }
                }
                print("top_index: {d}\n", .{top_index});
                print("cascade_end: {d}\n", .{cascade_end});
                const src = top3[cascade_end + 1 .. top_index + 1];
                const dst = top3[cascade_end..top_index];
                @memmove(dst, src);
                print("moved [{d}..{d}] to [{d}..{d}]\n", .{
                    cascade_end + 1,
                    top_index + 1,
                    cascade_end,
                    top_index,
                });
            }

            top3[top_index].count = count;
            top3[top_index].id = id;

            for (top3, 0..) |top, i| {
                print("[{d}] = {d} x {d}\n", .{ i, top.id, top.count });
            }
            print("\n", .{});
            break;
        }
    }

    for (top3, 0..) |top, i| {
        print("[{d}] = {d} x {d}\n", .{ i, top.id, top.count });
    }
    print("multiplied IDs: {d}\n", .{top3[0].id * top3[1].id * top3[2].id});
}
