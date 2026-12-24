-- Up and down to move. The machine is good, not perfect.
local me, it, score, theirs = 200, 200, 0, 0
local ball

local function serve(way)
  ball = { x = width() / 2, y = height() / 2, vx = 300 * way, vy = math.random(-160, 160) }
end

local function paddle(y, by)
  return math.max(50, math.min(height() - 50, y + by))
end

function tick(dt)
  if not ball then serve(1) end
  if held("up") then me = paddle(me, -420 * dt) end
  if held("down") then me = paddle(me, 420 * dt) end
  local want = math.max(-270 * dt, math.min(270 * dt, ball.y - it))
  it = paddle(it, want)

  ball.x, ball.y = ball.x + ball.vx * dt, ball.y + ball.vy * dt
  if ball.y < 10 then ball.y, ball.vy = 10, math.abs(ball.vy) end
  if ball.y > height() - 10 then ball.y, ball.vy = height() - 10, -math.abs(ball.vy) end

  local function bounce(y, way)
    ball.vx = way * math.min(math.abs(ball.vx) * 1.06, 900)
    ball.vy = ball.vy + (ball.y - y) * 5
    play("kick")
  end
  if ball.vx < 0 and ball.x < 36 and ball.x > 14 and math.abs(ball.y - me) < 50 then bounce(me, 1) end
  if ball.vx > 0 and ball.x > width() - 36 and ball.x < width() - 14 and math.abs(ball.y - it) < 50 then bounce(it, -1) end
  if ball.x < -20 then theirs = theirs + 1 play("choir", 90) serve(-1) end
  if ball.x > width() + 20 then score = score + 1 play("clap") serve(1) end
end

function draw()
  clear(INK)
  for y = 8, height(), 24 do rect(width() / 2 - 1, y, 2, 12, DRIED) end
  text(width() / 2 - 70, 10, score, BONE, 48, "heavy")
  text(width() / 2 + 46, 10, theirs, MUTED, 48, "heavy")
  rect(20, me - 40, 10, 80, BLOOD)
  rect(width() - 30, it - 40, 10, 80, BONE)
  if ball then disc(ball.x, ball.y, 8, WET) end
end
