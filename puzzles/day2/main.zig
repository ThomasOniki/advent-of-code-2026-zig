const std = @import("std");
const common = @import("common");
const input = @embedFile("input.txt");

fn getWaypoint(chr: u8) u32 {
    return switch (chr) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => std.debug.panic("Invalid instruction {c}!", .{chr}),
    };
}

fn getDistance(a: u32, b: u32) u32 {
    if (a < b) {
        return b - a;
    } else {
        return 6 + b - a;
    }
}

fn part1() void {
    var last_waypoint: u32 = 0;
    var distance: u32 = 0;

    for (input) |waypoint_char| {
        if (waypoint_char == '\n') {
            continue;
        }
        const waypoint: u32 = getWaypoint(waypoint_char);
        distance += getDistance(last_waypoint, waypoint);
        last_waypoint = waypoint;
    }

    std.debug.print("distance: {d}\n", .{distance});
}

fn part2() void {
    var counts = [6]u32{ 0, 0, 0, 0, 0, 0 };

    for (input) |waypoint_char| {
        if (waypoint_char == '\n') {
            continue;
        }
        const waypoint: u32 = getWaypoint(waypoint_char);
        counts[waypoint] += 1;
    }

    var distance: u32 = 0;

    var last_waypoint: u32 = 0;

    const colors = [6]u32{ 0, 5, 4, 3, 2, 1 };

    for (colors) |i| {
        std.debug.print("[{d}] = {d}\n", .{ i, counts[i] });
        if (counts[i] > 0) {
            distance += getDistance(last_waypoint, i);
            last_waypoint = i;
            distance += (counts[i] - 1) * 6;
        }
    }

    std.debug.print("distance: {d}\n", .{distance});
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    switch (common.get_part(allocator, init.minimal.args)) {
        .Part1 => part1(),
        .Part2 => part2(),
    }
}
