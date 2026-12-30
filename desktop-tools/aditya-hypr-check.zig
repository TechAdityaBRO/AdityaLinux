const std = @import("std");

extern "c" fn getenv(name: [*:0]const u8) ?[*:0]const u8;
extern "c" fn access(path: [*:0]const u8, mode: c_int) c_int;
extern "c" fn snprintf(buffer: [*c]u8, size: usize, format: [*:0]const u8, ...) c_int;
extern "c" fn system(command: [*:0]const u8) c_int;
extern "c" fn exit(status: c_int) noreturn;

pub fn main() void {
    const home = getenv("HOME") orelse {
        std.debug.print("ERROR: HOME is not set.\n", .{});
        exit(2);
    };

    const required = [_][*:0]const u8{
        "hyprland.lua",
        "envs.lua",
        "monitors.lua",
        "input.lua",
        "looknfeel.lua",
        "bindings.lua",
        "autostart.lua",
    };

    var failures: usize = 0;
    var path: [4096]u8 = undefined;
    for (required) |file| {
        const length = snprintf(path[0..].ptr, path.len, "%s/.config/hypr/%s", home, file);
        if (length < 0 or @as(usize, @intCast(length)) >= path.len) {
            std.debug.print("ERROR: config path is too long.\n", .{});
            exit(2);
        }
        if (access(@ptrCast(path[0..].ptr), 0) != 0) {
            std.debug.print("MISSING: ~/.config/hypr/{s}\n", .{file});
            failures += 1;
        } else {
            std.debug.print("OK: ~/.config/hypr/{s}\n", .{file});
        }
    }

    if (failures != 0) {
        std.debug.print("Hyprland config check failed: {d} file(s) missing.\n", .{failures});
        exit(1);
    }

    std.debug.print("All Aditya Linux Hyprland config modules are present.\n", .{});
    if (getenv("HYPRLAND_INSTANCE_SIGNATURE")) |signature| {
        if (signature[0] != 0) {
            std.debug.print("Checking active compositor with hyprctl configerrors.\n", .{});
            const status = system("hyprctl configerrors");
            if (status != 0) {
                std.debug.print("WARNING: hyprctl configerrors returned status {d}.\n", .{status});
                exit(1);
            }
        }
    } else {
        std.debug.print("No active Hyprland session; runtime error check skipped.\n", .{});
    }
}
