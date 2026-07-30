local FPS_CAP = 10

local HIDE_CURSOR = "\27[?25l"
local SHOW_CURSOR = "\27[?25h"

local WIDTH = 10
local ball = { x = 1, dir = 1 }
local SPEED = 10 -- pixel * second

-- [..........]  -- 1/FPS_CAP

local now = os.clock

local function update(dt)
  ball.x = ball.x + ball.dir * SPEED * dt
  if ball.x >= WIDTH the
    ball.x = WIDTH
    ball.dir = -1
  end
  if ball.x <= 1 then
    ball.x = 1
    ball.dir = 1
  end
  local i = 0
end

local function render(fps)
  local col = math.floor(ball.x + 0.5)
  local line = string.rep(".", col - 1) .. "@" .. string.rep(".", WIDTH - col)
  io.write(("\r[%s] %d FPS"):format(line, fps))
  io.flush()
end

io.write(HIDE_CURSOR)


local startTime = now()
local lastFrameStart = startTime - 1 / FPS_CAP

while true do
  -- frame start
  local frameStart = now()
  -- handle event
  -- update
  local dt = frameStart - lastFrameStart
  local fps = math.floor(1/dt + 0.5)
  update(dt)
  -- render
  render(fps)
  -- frame end
 
  lastFrameStart = frameStart
  while now() - frameStart < 1 / FPS_CAP do end

end

io.write(SHOW_CURSOR)