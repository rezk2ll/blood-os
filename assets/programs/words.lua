-- The words a text leans on. In the terminal: lua words.lua /home/readme.md
local text = input or arg[1] and read(arg[1]) or read("/home/readme.md")
if not text then error("no such file: " .. tostring(arg[1])) end

local seen, all = {}, {}
for word in text:lower():gmatch("%a+") do
  if not seen[word] then all[#all + 1] = word end
  seen[word] = (seen[word] or 0) + 1
end
table.sort(all, function(a, b)
  if seen[a] == seen[b] then return a < b end
  return seen[a] > seen[b]
end)
for i = 1, math.min(10, #all) do
  print(string.format("%3d  %-12s %s", seen[all[i]], all[i], ("#"):rep(seen[all[i]])))
end
