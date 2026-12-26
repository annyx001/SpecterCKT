local Background = require("src/background")

function love.load()
    love.graphics.setBackgroundColor(0.012, 0.012, 0.06)    -- setBackgroundColor to dark blue
end

function love.update(dt)
end

function love.draw()
    --Draw game world
    Background.draw()
end