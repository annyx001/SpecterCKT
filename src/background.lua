local Background = {}

--Add draw function
function Background.draw()
    local gridSize = 64     --pixels between grid lines
    local lineAlpha = 0.08  --opacity of grid lines
    local dotAlpha = 0.18   --opacity of grid dots
    local pulse = 0.8 + 0.2 * math.sin(love.timer.getTime() * 0.5) --pulsing effect for grid dots

    --Draw grid lines 
    love.graphics.setColor(0,1,1, lineAlpha * pulse)  --set color for grid lines (cyan)   
    --vertical lines
    for x = 0, SCREEN_WIDTH, gridSize do
        love.graphics.line(x, 0, x, SCREEN_HEIGHT)
    end
    --horizontal lines
    for y = 0, SCREEN_HEIGHT, gridSize do
        love.graphics.line(0, y, SCREEN_WIDTH, y)
    end

    --Draw intersection dots on grid lines
    love.graphics.setColor(0,1,1, dotAlpha * pulse) --set color for the intersection dots
    for x = 0, SCREEN_WIDTH, gridSize do
        for y = 0, SCREEN_HEIGHT, gridSize do
            love.graphics.circle("fill", x,y, 2)
        end
    end

        love.graphics.setColor(1,1,1)
end

return Background