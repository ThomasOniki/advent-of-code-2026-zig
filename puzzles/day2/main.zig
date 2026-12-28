const std = @import("std");

pub fn main() !void {
    const input = @embedFile("input.txt");
    var last_waypoint: u32 = 0;
    var distance: u32 = 0;
    for (input) |waypoint_char| {
        const waypoint: u32 = switch (waypoint_char) {
            'r' => 0,
            'o' => 1,
            'y' => 2,
            'g' => 3,
            'b' => 4,
            'v' => 5,
            '\n' => continue,
            else => std.debug.panic("Invalid waypoint '{c}'!", .{waypoint_char}),
        };
        if (last_waypoint < waypoint) {
            distance += waypoint - last_waypoint;
        } else {
            distance += 6 + waypoint - last_waypoint;
        }
        last_waypoint = waypoint;
    }

    std.debug.print("distance: {d}\n", .{distance});
}
