-- Veins that grow from wherever you press. Change a number, save, and watch.
local tips, lines = {}, {}

local function sprout(x, y, n)
  for i = 1, n do
    tips[#tips + 1] = { x = x, y = y, way = i / n * math.pi * 2 + math.random(), wide = 18 }
  end
end

function press(x, y)
  play("drip", 200 + y)
  sprout(x, y, 5)
end

function key(k)
  if k == "space" then tips, lines = {}, {} end
end

function tick(dt)
  if #lines == 0 and #tips == 0 then sprout(width() / 2, height() / 2, 7) end
  local alive = {}
  for _, t in ipairs(tips) do
    t.way = t.way + (math.random() - 0.5) * 0.7
    local x, y = t.x + math.cos(t.way) * 9, t.y + math.sin(t.way) * 9
    lines[#lines + 1] = { t.x, t.y, x, y, t.wide }
    t.x, t.y, t.wide = x, y, t.wide * 0.97
    if t.wide > 1.6 then alive[#alive + 1] = t end
    if t.wide > 4 and math.random() < 0.05 then
      alive[#alive + 1] = { x = x, y = y, way = t.way + 0.8, wide = t.wide * 0.7 }
    end
  end
  tips = alive
  while #lines > 4000 do table.remove(lines, 1) end
end

function draw()
  clear(INK)
  for _, l in ipairs(lines) do
    vein(l[1], l[2], l[3], l[4], l[5], l[5] * 0.97)
  end
  for _, t in ipairs(tips) do bead(t.x, t.y, t.wide * 0.8) end
  text(16, 12, "press anywhere. space cleans up", MUTED, 13)
end
