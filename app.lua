-- ==========================================================================
-- gui.lua - Full ANSI Text-Based GUI Desktop Environment Emulator
-- ==========================================================================

-- System Visual Color Layout Configurations (ANSI Escape Formats)
local CLEAR       = "\033[2J"
local HOME        = "\033[H"
local RESET       = "\033[0m"
local BOLD        = "\033[1m"
local BG_BLUE     = "\033[44m"
local BG_GRAY     = "\033[47m"
local FG_WHITE    = "\033[37m"
local FG_BLACK    = "\033[30m"
local FG_YELLOW   = "\033[33m"

-- Track which menu option is currently selected
local selected_item = 1
local total_items = 3

-- Helper function to draw text at precise grid coordinates
local function draw_at(row, col, text)
    print("\033[" .. row .. ";" .. col .. "H" .. text)
end

-- Render the full window design layout matrix
local function render_desktop()
    -- 1. Paint a solid Blue OS Background Canvas Frame
    io.write(BG_BLUE .. FG_WHITE)
    for r = 1, 20 do
        draw_at(r, 1, string.rep(" ", 60))
    end

    -- 2. Draw the Main Window Frame Border Box
    io.write(BG_GRAY .. FG_BLACK)
    for r = 4, 16 do
        draw_at(r, 10, string.rep(" ", 40))
    end

    -- 3. Draw Window Title Bar
    io.write("\033[40m" .. FG_YELLOW .. BOLD) -- Black title bar with yellow text
    draw_at(3, 10, " 🖥️ ScratchOS App Store v1.0.0          ")

    -- 4. Render Desktop Menu Control Options
    io.write(BG_GRAY .. FG_BLACK)
    draw_at(5, 12, "Select an application tool to launch:")

    -- Item 1 rendering check
    if selected_item == 1 then
        io.write("\033[41m" .. FG_WHITE .. BOLD) -- Highlight red if cursor active
    else
        io.write(BG_GRAY .. FG_BLACK)
    end
    draw_at(7, 14, " [1] Text Editor Tool (nano.lua)     ")

    -- Item 2 rendering check
    if selected_item == 2 then
        io.write("\033[41m" .. FG_WHITE .. BOLD)
    else
        io.write(BG_GRAY .. FG_BLACK)
    end
    draw_at(9, 14, " [2] Hardware Matrix Game (snake.lua)")

    -- Item 3 rendering check
    if selected_item == 3 then
        io.write("\033[41m" .. FG_WHITE .. BOLD)
    else
        io.write(BG_GRAY .. FG_BLACK)
    end
    draw_at(11, 14, " [3] Safe Shutdown Core (exit)       ")

    -- 5. Draw Visual Bottom System Status Bar Track
    io.write("\033[43m" .. FG_BLACK .. RESET .. "\033[43m" .. FG_BLACK) -- Yellow bar
    draw_at(18, 1, " 🕹️ Navigation: [W] UP  [S] DOWN  [ENTER] Execute  [Q] Quit OS ")
    io.write(RESET)
end

-- Clear out previous shell footprints to open visual workspace Canvas
io.write(CLEAR .. HOME)

-- Initial UI paint pass execution tracking metrics
render_desktop()

-- Main real-time keyboard polling tracking loops
-- Note: This is an interactive demo simulation sequence. 
-- In a real console, the user pushes commands to trigger state shifts.
