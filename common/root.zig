const std = @import("std");

const Part = enum {
    Part1,
    Part2,
};

pub fn get_part(allocator: std.mem.Allocator, args: std.process.Args) Part {
    const slice = args.toSlice(allocator) catch |err| std.debug.panic(
        "toSlice err: {}",
        .{err},
    );
    if (slice.len == 2 and std.mem.eql(u8, slice[1], "part1")) {
        return .Part1;
    }
    if (slice.len == 2 and std.mem.eql(u8, slice[1], "part2")) {
        return .Part2;
    }
    std.debug.print("Usage: day1 part1|part2", .{});
    std.process.exit(1);
}
