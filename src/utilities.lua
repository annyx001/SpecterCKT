local Utils = {}

-- Calculate the frame crop (visible region) for current animation frame
function Utils.getFrameCrop(spriteSheet, animationSettings)
    local frameIndex = animationSettings.currentFrame - 1       -- convert to 0 based
    local col = frameIndex % animationSettings.cols             -- which column
    local row =math.floor(frameIndex / animationSettings.cols)  -- which row 

    return love.graphics.newQuad(
        col * animationSettings.frameWidth,
        row * animationSettings.frameHeight,
        animationSettings.frameWidth,
        animationSettings.frameHeight,
        spriteSheet:getWidth(),
        spriteSheet:getHeight()
    )
end

-- Update animation frame
function Utils.updateAnimation(animationSettings, dt)
    animationSettings.timer = animationSettings.timer + dt

    if animationSettings.timer >= animationSettings.frameDuration then 
        animationSettings.timer = 0
        animationSettings.currentFrame = animationSettings.currentFrame + 1

        if animationSettings.currentFrame > animationSettings.totalFrames then
            animationSettings.currentFrame = 1
        end
    end
end

return Utils