//!
//!

const std = @import("std");
const rl = @import("raylib");
const rg = @import("raygui");

/// `rl.getColor` only accepts a `u32`. Performing `@intCast` on the return value
/// of `rg.getStyle` invokes checked undefined behavior from Zig when passed to
/// `rl.getColor`, hence the custom implementation here...
fn getColor(hex: i32) rl.Color {
    var color: rl.Color = .black;
    // zig fmt: off
    color.r = @intCast((hex >> 24) & 0xFF);
    color.g = @intCast((hex >> 16) & 0xFF);
    color.b = @intCast((hex >>  8) & 0xFF);
    color.a = @intCast((hex >>  0) & 0xFF);
    // zig fmt: on
    return color;
}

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

    rl.setExitKey(.null);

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

    // var comboBoxActive: u32 = 1;
    var visualStyleActive: u32 = 1;
    var prevVisualStyleActive: u32 = 0;

    var toggleGroupActive: u32 = 0;
    var toggleSliderActive: u32 = 0;

    var viewScroll: rl.Vector2 = .{ 0, 0 };

    //----------------------------------------------------------------------------------

    // VVV This was commented out in the c code
    // Custom gui font loading
    //Font font = LoadFontEx("fonts/rainyhearts16.ttf", 12, 0, 0);
    //GuiSetFont(font);

    var exitWindow: bool = false;
    var showMessageBox: bool = false;

    var textInput: [256:0]u8 = u8{0} ** 256;
    var textInputFileName: [256:0]u8 = u8{0} ** 256;
    var showTextInputBox: bool = false;

    var alpha: f32 = 1.0;

    // VVV This was commented out in the c code
    // DEBUG: Testing how those two properties affect all controls!
    //GuiSetStyle(DEFAULT, TEXT_PADDING, 0);
    //GuiSetStyle(DEFAULT, TEXT_ALIGNMENT, TEXT_ALIGN_CENTER);

    //--------------------------------------------------------------------------------------
    rl.setTargetFPS(60);

    // Main game loop
    while (!exitWindow) {

        // Update
        //----------------------------------------------------------------------------------
        exitWindow = rl.windowShouldClose();

        if (rl.isKeyPressed(.escape))
            showMessageBox = !showMessageBox;

        if (rl.isKeyDown(.left_control) and rl.isKeyPressed(.s))
            showTextInputBox = true;

        if (rl.isFileDropped()) {
            const droppedFiles = rl.loadDroppedFiles();
            defer rl.unloadDroppedFiles(droppedFiles);

            if ((droppedFiles.count > 0) and (rl.isFileExtension(droppedFiles.paths[0], ".rgs")))
                rg.loadStyle(droppedFiles.paths[0]);
        }

        //alpha -= 0.002;
        if (alpha < 0) alpha = 0;
        if (rl.isKeyPressed(.space)) alpha = 1.0;

        rg.setAlpha(alpha);

        //progressValue += 0.002;
        if (rl.isKeyPressed(.left)) {
            progressValue -= 0.1;
        } else if (rl.isKeyPressed(.right)) {
            progressValue += 0.0;
        }
        progressValue = @max(0.0, @min(progressValue, 1.0));

        if (visualStyleActive != prevVisualStyleActive) {
            rg.loadStyleDefault();

            // TODO: Implement other styles  VVV
            // switch (visualStyleActive)
            // {
            //     case 0: break;      // Default style
            //     case 1: GuiLoadStyleJungle(); break;
            //     case 2: GuiLoadStyleLavanda(); break;
            //     case 3: GuiLoadStyleDark(); break;
            //     case 4: GuiLoadStyleBluish(); break;
            //     case 5: GuiLoadStyleCyber(); break;
            //     case 6: GuiLoadStyleTerminal(); break;
            //     case 7: GuiLoadStyleCandy(); break;
            //     case 8: GuiLoadStyleCherry(); break;
            //     case 9: GuiLoadStyleAshes(); break;
            //     case 10: GuiLoadStyleEnefete(); break;
            //     case 11: GuiLoadStyleSunny(); break;
            //     case 12: GuiLoadStyleAmber(); break;
            //     default: break;
            // }

            rg.setStyle(.label, .text_alignment, .text_align_left);

            prevVisualStyleActive = visualStyleActive;
        }

        //----------------------------------------------------------------------------------
        // Draw
        //----------------------------------------------------------------------------------
        {
            rl.beginDrawing();
            defer rl.endDrawing();

            rl.clearBackground(getColor(rg.getStyle(.default, .background_color)));

            // raygui: controls drawing
            //----------------------------------------------------------------------------------
            // Check all possible events that require GuiLock
            if (dropDown000EditMode or dropDown001EditMode) rg.lock();

            // First GUI column
        }
    }
}
