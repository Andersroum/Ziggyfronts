const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var buffer: [4096]u8 = undefined;
    var file_writer = std.Io.File.stdout().writer(init.io, &buffer);
    const stdout = &file_writer.interface;

    try stdout.print("hey man\n", .{});
    try stdout.flush();
}
