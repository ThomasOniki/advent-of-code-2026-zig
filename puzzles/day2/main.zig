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

fn part1() void {
    var last_waypoint: u32 = 0;
    var distance: u32 = 0;

    for (input) |waypoint_char| {
        if (waypoint_char == '\n') {
            continue;
        }
        const waypoint: u32 = getWaypoint(waypoint_char);
        if (last_waypoint < waypoint) {
            distance += waypoint - last_waypoint;
        } else {
            distance += 6 + waypoint - last_waypoint;
        }
        last_waypoint = waypoint;
    }

    std.debug.print("distance: {d}\n", .{distance});
}

fn part2() void {
    @panic("Part2 isn't implemented!");
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.arena.allocator();
    switch (common.get_part(allocator, init.minimal.args)) {
        .Part1 => part1(),
        .Part2 => part2(),
    }
}
