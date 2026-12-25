# Programs

A program is a `.lua` file. Open it from files, or type `lua` and its path. Keep it open next to the editor: it starts again each time you save. `F5` starts it again too.

[veins.lua](veins.lua) and [pong.lua](pong.lua) are short, and good to change.

```
local x = 0

function tick(dt)
  x = (x + 80 * dt) % width()
end

function draw()
  clear(INK)
  bead(x, height() / 2, 30)
end
```

## What you write

- `tick(dt)` runs before each frame, with the seconds since the last one
- `draw()` paints the window
- `press(x, y)`, `drag(x, y)` and `release(x, y)` follow the mouse
- `wheel(by)` and `key(name)`, where the name is a letter, `space`, `enter`, `up` and so on

## Drawing

- `clear(color)`
- `rect(x, y, w, h, color)`
- `disc(x, y, r, color)` and `drop(x, y, r, color)`
- `line(x0, y0, x1, y1, color, width)`
- `text(x, y, words, color, size, font)`, where the font is `"bold"` or `"heavy"`
- `bead(x, y, r)`, a wet ball
- `vein(x0, y0, x1, y1, from, to)`, round, and as wide as you say at each end

The colors are `INK`, `PANEL`, `BLOOD`, `WET`, `DRIED`, `BONE` and `MUTED`, or `rgb(220, 31, 58)`.

## The rest

- `width()`, `height()`, `mouse()` and `held(key)`
- `play(sound, pitch, volume)` with `kick`, `snare`, `hat`, `clap`, `bass`, `choir` or `drip`
- `read(path)`, `write(path, text)`, `files(folder)` and `remove(path)`
- `say(text)`, `open(path)`, `close()`, `now()` and `clock()`

In the terminal, `lua words.lua a b` puts what follows the name in `arg`, and what you pipe in is `input`.
