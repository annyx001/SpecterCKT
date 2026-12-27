local Player = {}

local SizeScale = 0.10

-- CREATE a new player - player's data
function Player.new(x, y)
    return{
        x = x,                      -- x-coord
        y = y,                      -- y-coord
        currentSprite = "front",    -- current sprite to use (default to front facing)
        movingSpeed = 200           -- normal movement speed (pixels per sec)
    }
end

-- LOAD player's sprite (assets and animation settings)
function Player.load(player)

    --idle sprites
    player.idleSprites = 
    {
        front = love.graphics.newImage("assets/images/player/player_idle_front.png"),
        back = love.graphics.newImage("assets/images/player/player_idle_back.png"),
        left = love.graphics.newImage("assets/images/player/player_idle_left.png"),
        right = love.graphics.newImage("assets/images/player/player_idle_right.png")
    } 

    -- walking sprites
    player.walkSprites = 
    {
        front = love.graphics.newImage("assets/images/player/player_walking_front.png"),
        back = love.graphics.newImage("assets/images/player/player_walking_back.png"),
        left = love.graphics.newImage("assets/images/player/player_walking_left.png"),
        right = love.graphics.newImage("assets/images/player/player_walking_right.png")
    }

    -- settings for animation
    player.animationSettings = 
    {
        -- front spritesheet is 1400 x 2416
        front = {
            frameWidth   = 350,     -- width of each frame in spriteSheet (1400/4 = 350)
            frameHeight  = 604,     -- height of each frame in spriteSheet (2416/4 = 604)
            cols         = 4,       -- total columns in spritesheet
            rows         = 4,       -- total rows in spritesheet
            totalFrames  = 16,      -- totalFrames
            currentFrame = 1,     
            speed        = 0.075    -- second per frame (adjust for faster/slower)
        },

        -- back spritesheet is 1464 x 2288
        back = {
            frameWidth   = 366,     -- width of each frame in spriteSheet (1464/4 = 366)
            frameHeight  = 572,     -- height of each frame in spriteSheet (2288/4 = 572)
            cols         = 4,       -- total columns in spritesheet
            rows         = 4,       -- total rows in spritesheet
            totalFrames  = 16,      -- totalFrames
            currentFrame = 1,       -- which frame we currently on
            speed        = 0.075    -- second per frame (adjust for faster/slower)
        },

        -- left spritesheet is 1400 x 2320
        left = {
            frameWidth   = 350,     -- width of each frame in spriteSheet (1400/a = 350)
            frameHeight  = 580,     -- height of each frame in spriteSheet (2320/4 = 580)
            cols         = 4,
            rows         = 4,
            totalFrames  = 16,
            currentFrame = 1,
            speed        = 0.075
        },

        -- right spritesheet is 1400 x 2304
        right = {
            frameWidth   = 350,  -- width of each frame in spritesheet (1400/4 = 350)
            frameHeight  = 576,  -- height of each frame in spritesheet (2304/4 = 576)
            cols         = 4,    -- columns in sheet
            rows         = 4,    -- rows in sheet
            totalFrames  = 16,   -- total frames
            currentFrame = 1,    
            speed        = 0.075
        }
    }
end

-- UPDATE player's movement 
function Player.update(player, dt)
    local isMoving = false

    --Move UP (w or up arrow)
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        player.y = player.y - player.movingSpeed * dt
        isMoving = true
        player.currentSprite = "back"
    end

    -- Move DOWN (s or down arrow)
    if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        player.y = player.y + player.movingSpeed * dt
        isMoving = true
        player.currentSprite = "front"
    end

    -- Move LEFT (a or left arrow)
    if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
        player.x = player.x - player.movingSpeed * dt
        isMoving = true
        player.currentSprite = "left"
    end

    -- Move RIGHT (d or right arrow)
    if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
        player.x = player.x + player.movingSpeed * dt
        isMoving = true
        player.currentSprite = "right"
    end
end

function Player.draw(player)
    local sprite = player.idleSprites[player.currentSprite]
    love.graphics.draw(sprite, player.x, player.y, 0, SizeScale, SizeScale)
end

return Player