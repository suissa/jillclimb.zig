//! Borrowed formatter parts and their positions in a localized range.
//! Labels are UTF-8. Prepared digits use the same UTF-16 representation as guest strings.

pub const Part = union(enum) {
    text: []const u8,
    digits: []const u16,
};

pub const Source = enum {
    start,
    end,
    shared,

    pub fn name(self: Source) []const u8 {
        return switch (self) {
            .start => "startRange",
            .end => "endRange",
            .shared => "shared",
        };
    }
};
