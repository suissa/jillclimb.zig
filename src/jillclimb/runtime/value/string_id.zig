//! Nominal handle for one interned UTF-16 string slot.

pub const StringId = struct {
    value: u32,

    pub fn init(index: u32) StringId {
        return .{ .value = index };
    }

    pub fn index(self: StringId) u32 {
        return self.value;
    }
};
