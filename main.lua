local Background = require("src/background")
local Player = require("src/player")

local player

function love.load()
    love.graphics.setBackgroundColor(0.012, 0.012, 0.06) -- setBackgroundColor to dark blue
    
    player = Player.new(SCREEN_WIDTH / 2, SCREEN_HEIGHT / 2) -- initialize player in center of screen
    Player.load(player)
end

function love.update(dt)
    Player.update(player, dt)
end

function love.draw()
    
    --Draw game world
    Background.draw()
    Player.draw(player)
end