#import <objc/Object.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

@interface AdityaSessionReport : Object
+ (int)run;
@end

@implementation AdityaSessionReport
+ (int)run {
    int failures = 0;
    const char *session = getenv("XDG_SESSION_TYPE");
    const char *display = getenv("WAYLAND_DISPLAY");
    const char *instance = getenv("HYPRLAND_INSTANCE_SIGNATURE");

    puts("Aditya Linux — session diagnostics");

    if (session != NULL && strcmp(session, "wayland") == 0) {
        puts("[OK] XDG_SESSION_TYPE=wayland");
    } else {
        puts("[FAIL] XDG_SESSION_TYPE is not wayland");
        failures++;
    }

    if (display != NULL && display[0] != '\0') {
        printf("[OK] WAYLAND_DISPLAY=%s\n", display);
    } else {
        puts("[FAIL] WAYLAND_DISPLAY is not set");
        failures++;
    }

    if (instance != NULL && instance[0] != '\0') {
        puts("[OK] Hyprland instance signature is present");
    } else {
        puts("[FAIL] No active Hyprland instance was detected");
        failures++;
    }

    if (access("/usr/bin/hyprctl", X_OK) == 0) {
        puts("[OK] hyprctl is installed");
    } else {
        puts("[FAIL] /usr/bin/hyprctl is missing");
        failures++;
    }

    printf("Session checks: %s\n", failures == 0 ? "PASS" : "FAIL");
    return failures == 0 ? 0 : 1;
}
@end

int main(void) {
    return [AdityaSessionReport run];
}
