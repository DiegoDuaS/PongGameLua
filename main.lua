local paddle = {
    w = 100,
    h = 20,
    speed = 400
}
paddle.x = love.graphics.getWidth() / 2 - paddle.w / 2
paddle.y = love.graphics.getHeight() - 40

local MAX_BALL_SPEED = 600

local ball = {
    w = 16,
    h = 16,
    speed = 300,
    dx = 1,
    dy = -1
}
ball.x = love.graphics.getWidth() / 2 - ball.w / 2
ball.y = love.graphics.getHeight() / 2

local blocks = {}
local blockRows = 5
local blockCols = 8
local blockW = 80
local blockH = 25
local blockPadding = 10
local blockOffsetX = 40
local blockOffsetY = 50

for row = 1, blockRows do
    for col = 1, blockCols do
        table.insert(blocks, {
            x = blockOffsetX + (col - 1) * (blockW + blockPadding),
            y = blockOffsetY + (row - 1) * (blockH + blockPadding),
            w = blockW,
            h = blockH,
            active = true
        })
    end
end

local function checkCollision(a, b)
    return a.x < b.x + b.w and
        a.x + a.w > b.x and
        a.y < b.y + b.h and
        a.y + a.h > b.y
end

function love.update(dt)
    if love.keyboard.isDown("left") or love.keyboard.isDown("a") then
        paddle.x = paddle.x - paddle.speed * dt
    end
    if love.keyboard.isDown("right") or love.keyboard.isDown("d") then
        paddle.x = paddle.x + paddle.speed * dt
    end

    if paddle.x < 0 then paddle.x = 0 end
    if paddle.x + paddle.w > love.graphics.getWidth() then
        paddle.x = love.graphics.getWidth() - paddle.w
    end

    ball.x = ball.x + ball.dx * ball.speed * dt
    ball.y = ball.y + ball.dy * ball.speed * dt

    if ball.x <= 0 then
        ball.x = 0
        ball.dx = -ball.dx
    end
    if ball.x + ball.w >= love.graphics.getWidth() then
        ball.x = love.graphics.getWidth() - ball.w
        ball.dx = -ball.dx
    end
    if ball.y <= 0 then
        ball.y = 0
        ball.dy = -ball.dy
    end

    if ball.y + ball.h >= love.graphics.getHeight() then
        print("Game Over")
        love.event.quit()
        return
    end

    if checkCollision(ball, paddle) and ball.dy > 0 then
        ball.dy = -ball.dy
        ball.speed = math.min(ball.speed + 30, MAX_BALL_SPEED)
        ball.y = paddle.y - ball.h
    end

    for i, block in ipairs(blocks) do
        if block.active and checkCollision(ball, block) then
            block.active = false
            ball.dy = -ball.dy
            break
        end
    end

    local allDestroyed = true
    for i, block in ipairs(blocks) do
        if block.active then
            allDestroyed = false
            break
        end
    end
    if allDestroyed then
        print("You Win!")
        love.event.quit()
    end
end

function love.draw()
    love.graphics.setColor(1, 1, 1)
    love.graphics.rectangle("fill", paddle.x, paddle.y, paddle.w, paddle.h)

    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle("fill", ball.x, ball.y, ball.w, ball.h)

    love.graphics.setColor(0, 1, 0)
    for i, block in ipairs(blocks) do
        if block.active then
            love.graphics.rectangle("fill", block.x, block.y, block.w, block.h)
        end
    end
end
