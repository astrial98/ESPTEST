-- ==========================================================================
-- graph.lua - 640x480 High-Resolution Vector Geometry Graphics Test
-- ==========================================================================

print("Initializing high-resolution pixel mapping pipeline...")

-- 1. Reset Canvas buffer memory map to absolute Black (0)
dx_clear(0)

-- 2. Draw a massive cross alignment grid using high-res pixel lines
-- API Syntax: dx_draw_line(startX, startY, endX, endY, color)
dx_draw_line(320, 0, 320, 480, 1) -- Vertical line center divider
dx_draw_line(0, 240, 640, 240, 1) -- Horizontal line center divider

-- 3. Render a high-resolution nested box layout loop
for size = 20, 100, 20 do
    dx_draw_line(320 - size, 240 - size, 320 + size, 240 - size, 1) -- Top
    dx_draw_line(320 + size, 240 - size, 320 + size, 240 + size, 1) -- Right
    dx_draw_line(320 + size, 240 + size, 320 - size, 240 + size, 1) -- Bottom
    dx_draw_line(320 - size, 240 + size, 320 - size, 240 - size, 1) -- Left
end

-- 4. FLUSH OFF-SCREEN FRAME BUFFER TO YOUR PYGAME COMPUTER SCREEN
dx_present()

print("High-res rendering sequence successfully executed.")
