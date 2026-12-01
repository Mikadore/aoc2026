const std = @import("std");
const input = @embedFile("ids.txt");

pub fn main() !void {
    var lines = std.mem.splitSequence(u8, input, "\n");
    var counts = std.AutoHashMap(u32, u32).init(std.heap.page_allocator);
    
    while (lines.next()) |line| {
        const value = try std.fmt.parseInt(u32, line, 10);
        const count = try counts.getOrPutValue(value, 0);
        try counts.put(value, count.value_ptr.* + 1);
    }

    var top_3 = [_] struct { id: u32, count: u32 } {
        .{ .id=0, .count=0 },
        .{ .id=0, .count=0 },
        .{ .id=0, .count=0 },
    };

    var min_3 = [_] struct { id: u32, count: u32 } {
        .{ .id=0, .count=std.math.maxInt(u32) },
        .{ .id=0, .count=std.math.maxInt(u32) },
        .{ .id=0, .count=std.math.maxInt(u32) },
    };

    var iter = counts.iterator();
    while(iter.next()) |entry| {
        const id = entry.key_ptr.*;
        const count = entry.value_ptr.*;

        if (count > top_3[0].count) {
            top_3[2] = top_3[1];
            top_3[1] = top_3[0];
            top_3[0] = .{ .id=id, .count=count };
        } else if (count > top_3[1].count) {
            top_3[2] = top_3[1];
            top_3[1] = .{ .id=id, .count=count };
        } else if (count > top_3[2].count) {
            top_3[2] = .{ .id=id, .count=count };
        }

        if (count < min_3[0].count) {
            min_3[2] = min_3[1];
            min_3[1] = min_3[0];
            min_3[0] = .{ .id=id, .count=count };
        } else if (count < min_3[1].count) {
            min_3[2] = min_3[1];
            min_3[1] = .{ .id=id, .count=count };
        } else if (count < min_3[2].count) {
            min_3[2] = .{ .id=id, .count=count };
        }
    }
    const max3_mul = top_3[0].id * top_3[1].id * top_3[2].id;
    std.debug.print("Max 3 multiplied: {}\n", .{max3_mul});
    const min3_mul = min_3[0].id * min_3[1].id * min_3[2].id;
    std.debug.print("Min 3 multiplied: {}\n", .{min3_mul});
}