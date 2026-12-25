//! Nominal handle for one interned UTF-16 string slot.

pub const StringId = struct {
    value: u32,

    pub fn init(slot: u32) StringId {
        return .{ .value = slot };
    }

    pub fn index(self: StringId) u32 {
        return self.value;
    }
};
