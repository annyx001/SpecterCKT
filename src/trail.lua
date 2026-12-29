-- Trail of spots the player leaves behind
local Trail = {}

local DROP_TIME = 0.15

function Trail.new()
    return{
        pointTrail = {},
        timer = 0
    }
end

function Trail.update(trail, player, dt)
    -- Track player's coordinates and drop a trail point
    if not player.isMoving then -- if player is not moviing then drop nothing
        return 
    end

    trail.timer = trail.timer + dt

    if trail.timer >= DROP_TIME then 
        trail.timer = 0 -- reset timer
        table.insert(trail.pointTrail, {x = player.x, y = player.y}) -- add player's coordinate
    end
end

function Trail.draw(trail)
    love.graphics.setColor(0,1,1,1)

    for _, point in ipairs(trail.pointTrail) do
        love.graphics.circle("fill", point.x, point.y, 4)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

return Trail