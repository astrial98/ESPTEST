-- ==========================================================================
-- vector_demo.lua - High-Resolution 640x480 Geometry App using ScratchX
-- ==========================================================================

print("Initializing high-resolution pixel mapping pipeline...")

-- 1. Reset Canvas buffer array map to absolute Black
dx_clear(0)

-- 2. Draw a massive geometric cross alignment grid using high-res pixel lines
-- dx_draw_line(startX, startY, endX, endY, color_state)
dx_draw_line(320, 0, 320, 480, 1) -- Verticle layout line dividing screen directly in half
dx_draw_line(0, 240, 640, 240, 1) -- Horizontal layout line dividing screen directly in half

-- 3. Render a high-resolution geometric box frame structure
dx_draw_line(220, 140, 420, 140, 1) -- Top border
dx_draw_line(420, 140, 420, 340, 1) -- Right border
dx_draw_line(420, 340, 220, 340, 1) -- Bottom border
dx_draw_line(220, 340, 220, 140, 1) -- Left border

-- 4. Draw intersecting geometric depth vectors to create a 3D illusion layout
dx_draw_line(220, 140, 170, 90, 1)
dx_draw_line(420, 140, 470, 90, 1)
dx_draw_line(420, 340, 470, 290, 1)
dx_draw_line(220, 340, 170, 290, 1)

-- 5. FLUSH INTERNALLY PACED MEMORY MAP FORWARD TO VIRTUAL CRT DISPLAY SCREEN
dx_present()

print("High-res rendering sequence successfully executed.")
