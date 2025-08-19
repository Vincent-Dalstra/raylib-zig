//!
//!

const std = @import("std");
const rl = @import("raylib");
const rg = @import("raygui");

// /// `rl.getColor` only accepts a `u32`. Performing `@intCast` on the return value
// /// of `rg.getStyle` invokes checked undefined behavior from Zig when passed to
// /// `rl.getColor`, hence the custom implementation here...
// fn getColor(hex: i32) rl.Color {
//     var color: rl.Color = .black;
//     // zig fmt: off
//     color.r = @intCast((hex >> 24) & 0xFF);
//     color.g = @intCast((hex >> 16) & 0xFF);
//     color.b = @intCast((hex >>  8) & 0xFF);
//     color.a = @intCast((hex >>  0) & 0xFF);
//     // zig fmt: on
//     return color;
// }

//------------------------------------------------------------------------------------
// Program main entry point
//------------------------------------------------------------------------------------
pub fn main() !void {

    // Initialization
    //---------------------------------------------------------------------------------------
    const screenWidth = 960;
    const screenHeight = 560;

    rl.initWindow(screenWidth, screenHeight, "raygui - controls test suite");
    defer rl.closeWindow();

    // GUI controls initialization
    //----------------------------------------------------------------------------------

    var dropdownBox000Active: u32 = 0;
    var dropDown000EditMode: bool = false;

    var dropDownBox001Active: u32 = 0;
    var dropDown001EditMode: bool = false;

    var spinner001Value: u32 = 0;
    var spinnerEditMode: bool = false;

    var valueBox002Value: u32 = 0;
    var valueBoxEditMode: bool = false;

    var textBoxText: [64:0]u8 = "Text box";
    var textBoxEditMode: bool = false;

    var textBoxMultiText: [1024:0]u8 =
        \\Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.
        \\
        \\Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.
        \\
        \\Thisisastringlongerthanexpectedwithoutspacestotestcharbreaksforthosecases,checkingifworkingasexpected.
        \\
        \\Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.
    ;
    var textBoxMultiEditMode: bool = false;

    var listViewScrollIndex: u32 = 0;
    var listViewActive: i32 = -1;

    var listViewExScrollIndex: u32 = 0;
    var listViewExActive: u32 = 2;
    var listViewExFocus: i32 = -1;

    // TODO: Convert this to zig
    //const char *listViewExList[8] = { "This", "is", "a", "list view", "with", "disable", "elements", "amazing!" };

    var colorPickerValue: rl.Color = .red;

    var sliderValue: f32 = 50.0;
    var sliderBarValue: f32 = 60;
    var progressValue: f32 = 0.1;

    var forceSquaredChecked: bool = false;

    var alphaValue: f32 = 0.5;

    //--------------------------------------------------------------------------------------
    rl.setTargetFPS(60);

    // Main game loop
    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(getColor(color_int));

        if (rg.button(.init(24, 24, 120, 30), "#191#Show Message"))
            show_message_box = true;

        if (show_message_box) {
            const result = rg.messageBox(
                .init(85, 70, 250, 100),
                "#191#Message Box",
                "Hi! This is a message",
                "Nice;Cool",
            );

            if (result >= 0) show_message_box = false;
        }
    }
}
