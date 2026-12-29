local Player = {}
local Utils = require("src/utilities")

-- CREATE a new player - player's data
function Player.new(x, y)
    return {
        x = x,                   -- x-coord
        y = y,                   -- y-coord
        currentSprite = "front", -- current sprite to use (default to front facing)
        isMoving = false,
        movingSpeed = 200,       -- normal movement speed (pixels per sec)
        walkScaleX = 0.12,       -- scale for walk sprite
        walkScaleY = 0.12,
        idleScaleX = 0.10,       -- scale for idle sprite
        idleScaleY = 0.10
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
            frameWidth    = 350,   -- width of each frame in spriteSheet (1400/4 = 350)
            frameHeight   = 604,   -- height of each frame in spriteSheet (2416/4 = 604)
            cols          = 4,     -- total columns in spritesheet
            rows          = 4,     -- total rows in spritesheet
            totalFrames   = 16,    -- totalFrames
            currentFrame  = 1,
            frameDuration = 0.075, -- second per frame (adjust for faster/slower)
            timer         = 0
        },

        -- back spritesheet is 1464 x 2288
        back = {
            frameWidth    = 366,   -- width of each frame in spriteSheet (1464/4 = 366)
            frameHeight   = 572,   -- height of each frame in spriteSheet (2288/4 = 572)
            cols          = 4,     -- total columns in spritesheet
            rows          = 4,     -- total rows in spritesheet
            totalFrames   = 16,    -- totalFrames
            currentFrame  = 1,     -- which frame we currently on
            frameDuration = 0.075, -- how long each frame in spritesheet is shown before next frame (adjust for faster/slower)
            timer         = 0
        },

        -- left spritesheet is 1400 x 2320
        left = {
            frameWidth    = 350, -- width of each frame in spriteSheet (1400/a = 350)
            frameHeight   = 580, -- height of each frame in spriteSheet (2320/4 = 580)
            cols          = 4,
            rows          = 4,
            totalFrames   = 16,
            currentFrame  = 1,
            frameDuration = 0.075,
            timer         = 0
        },

        -- right spritesheet is 1400 x 2304
        right = {
            frameWidth    = 350, -- width of each frame in spritesheet (1400/4 = 350)
            frameHeight   = 576, -- height of each frame in spritesheet (2304/4 = 576)
            cols          = 4,   -- columns in sheet
            rows          = 4,   -- rows in sheet
            totalFrames   = 16,  -- total frames
            currentFrame  = 1,
            frameDuration = 0.075,
            timer         = 0
        }
    }

    -- Calculate player's size on screen
    local frame = player.animationSettings.front
    player.width = frame.frameWidth * player.walkScaleX
    player.height = frame.frameHeight * player.walkScaleY
end

-- HELPER FUNCTIONS FOR UPDATING PLAYER
-- Move player with WASD or arrow keys
local function move(player, dt)
    local isMoving = false

    -- Two keys at once would be 1.41x too fast, so slow down (1 / 1.41 = 0.7071)
    local upOrDown = love.keyboard.isDown("w", "up", "s", "down")
    local leftOrRight = love.keyboard.isDown("a", "left", "d", "right")
    local speed = player.movingSpeed

    if upOrDown and leftOrRight then
        speed = speed * 0.7071 --speed when moving diagonally
    end

    --Move UP (w or up arrow)
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        player.y = player.y - speed * dt
        isMoving = true
        player.currentSprite = "back"
    end

    -- Move DOWN (s or down arrow)
    if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        player.y = player.y + speed * dt
        isMoving = true
        player.currentSprite = "front"
    end

    -- Move LEFT (a or left arrow)
    if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
        player.x = player.x - speed * dt
        isMoving = true
        player.currentSprite = "left"
    end

    -- Move RIGHT (d or right arrow)
    if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
        player.x = player.x + speed * dt
        isMoving = true
        player.currentSprite = "right"
    end

    -- Track if player is moving (store on player.isMoving for draw func to use)
    player.isMoving = isMoving
end

local function keepPlayerOnScreen(player)
    local halfWidth = player.width / 2
    local halfHeight = player.height / 2

    -- left/right side of screen
    if player.x < halfWidth then 
        player.x = halfWidth
    end
    if player.x > SCREEN_WIDTH - halfWidth then
        player.x = SCREEN_WIDTH - halfWidth
    end

    -- top/bottom side of screen
    if player.y < halfHeight then
        player.y = halfHeight
    end
    if player.y > SCREEN_HEIGHT - halfHeight then
        player.y = SCREEN_HEIGHT - halfHeight
    end
end

-- Animate player
local function animate(player, dt)
    --Update walking animation
    if player.isMoving then
        --Get animation settings for current direction
        local animationSettings = player.animationSettings[player.currentSprite]
        Utils.updateAnimation(animationSettings, dt)
    else
        -- Reset all animations when not moving
        for _, currentDirection in pairs(player.animationSettings) do
            currentDirection.currentFrame = 1
            currentDirection.timer = 0
        end
    end
end

-- UPDATE player
function Player.update(player, dt)
    move(player, dt)
    keepPlayerOnScreen(player)
    animate(player, dt)
end

-- DRAW the player
function Player.draw(player)
    love.graphics.setColor(1, 1, 1, 1)

    -- If player is moving then play the walking animation
    if player.isMoving then
        local walkSprite = player.walkSprites[player.currentSprite] -- get current walk sprite sheet (front, back, left or right)
        local animationSettings = player.animationSettings[player.currentSprite] -- get animationSettings for current walk sprite
        local currentFrame = Utils.getFrameCrop(walkSprite, animationSettings)

        love.graphics.draw(
            walkSprite,
            currentFrame,
            player.x,
            player.y,
            0,
            player.walkScaleX,
            player.walkScaleY,
            animationSettings.frameWidth / 2,
            animationSettings.frameHeight / 2
        )
    else
        -- If not moving then use idle sprite
        local idleSprite = player.idleSprites[player.currentSprite]
        local w = idleSprite:getWidth()
        local h = idleSprite:getHeight()

        love.graphics.draw(
            idleSprite,
            player.x,
            player.y,
            0,
            player.idleScaleX,
            player.idleScaleY,
            w / 2,
            h / 2
        )
    end
end

return Player
