const std = @import("std");

pub const intl_part = @import("jillclimb/runtime/builtins/intl_part.zig");
pub const string_id = @import("jillclimb/runtime/value/string_id.zig");
pub const string_unit = @import("jillclimb/runtime/builtins/string_unit.zig");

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

test "StringId preserves its nominal u32 slot" {
    const handle = string_id.StringId.init(0xFFFE_1234);
    try std.testing.expectEqual(@as(u32, 0xFFFE_1234), handle.index());
}

test "string unit identifiers round-trip every UTF-16 code unit" {
    for (0..65_536) |index| {
        const unit: u16 = @intCast(index);
        const handle = string_unit.id(unit);
        const result = string_unit.get(handle) orelse return error.MissingUnit;
        try std.testing.expectEqual(@as(usize, 1), result.len);
        try std.testing.expectEqual(unit, result[0]);
    }
}

test "string unit lookup rejects handles outside the reserved interval" {
    try std.testing.expect(string_unit.get(string_id.StringId.init(0xFFFD_FFFF)) == null);
    try std.testing.expect(string_unit.get(string_id.StringId.init(0xFFFF_0000)) == null);
}
