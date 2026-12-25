const std = @import("std");

pub const intl_part = @import("jillclimb/runtime/builtins/intl_part.zig");

test "intl part source names match Rust contract" {
    try std.testing.expectEqualStrings("startRange", intl_part.Source.start.name());
    try std.testing.expectEqualStrings("endRange", intl_part.Source.end.name());
    try std.testing.expectEqualStrings("shared", intl_part.Source.shared.name());
}

test "intl part text variant borrows its UTF-8 slice" {
    const source = "March";
    const part: intl_part.Part = .{ .text = source };
    try std.testing.expectEqualStrings(source, part.text);
}

test "intl part digits variant borrows UTF-16 code units without normalization" {
    const source = [_]u16{ 0x0031, 0xD83D, 0xDE00 };
    const part: intl_part.Part = .{ .digits = source[0..] };
    try std.testing.expectEqualSlices(u16, source[0..], part.digits);
}
