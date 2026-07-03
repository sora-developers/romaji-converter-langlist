const std = @import("std");
const RomajiMap = @import("RomajiMap.zig").RomajiMap;

pub const RomajiConverter = struct {
    const max_chunk_len: usize = 8;

    pub fn toHiragana(allocator: std.mem.Allocator, input: []const u8) ![]u8 {
        if (input.len == 0) {
            return try allocator.dupe(u8, input);
        }

        var out = std.ArrayList(u8).init(allocator);
        errdefer out.deinit();
        try out.ensureTotalCapacityPrecise(input.len + 16);

        var i: usize = 0;
        while (i < input.len) {
            const max_len = @min(max_chunk_len, input.len - i);
            var matched: ?[]const u8 = null;
            var matched_len: usize = 0;

            var len = max_len;
            while (len >= 1) : (len -= 1) {
                const chunk = input[i .. i + len];
                if (RomajiMap.find(chunk)) |kana| {
                    matched = kana;
                    matched_len = len;
                    break;
                }
            }

            if (matched) |kana| {
                try out.appendSlice(kana);
                i += matched_len;
            } else {
                try out.append(input[i]);
                i += 1;
            }
        }

        return try out.toOwnedSlice();
    }
};
