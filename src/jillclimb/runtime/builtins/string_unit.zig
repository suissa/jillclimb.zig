//! Immutable single-unit strings for ECMAScript string exotic properties.
//! Reading an index produces a canonical one-unit string without mutating the heap.

const value = @import("../value/string_id.zig");

pub const BASE: u32 = 0xfffe_0000;
const COMPTIME_BRANCH_QUOTA: u32 = 100_000;

fn initializeUnits() [65_536]u16 {
    @setEvalBranchQuota(COMPTIME_BRANCH_QUOTA);

    var units: [65_536]u16 = undefined;
    for (units[0..], 0..) |*unit, ordinal| {
        unit.* = @intCast(ordinal);
    }
    return units;
}

const UNITS = initializeUnits();

pub fn id(unit: u16) value.StringId {
    return value.StringId.init(BASE | @as(u32, unit));
}

pub fn get(handle: value.StringId) ?[]const u16 {
    const index = handle.index();
    if (index < BASE) return null;

    const offset: usize = @intCast(index - BASE);
    if (offset >= UNITS.len) return null;

    return UNITS[offset .. offset + 1];
}
