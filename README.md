# Blood OS

[![ci](https://github.com/rezk2ll/blood-os/actions/workflows/ci.yml/badge.svg)](https://github.com/rezk2ll/blood-os/actions/workflows/ci.yml)

A desktop operating system written from scratch in [Blood](https://blood-lang.org), from the boot sector to the web browser. It starts as a liquid that spells its name, then drops you into an artery, and that is your desktop. The CPU draws all of it, at 60 frames per second on the default 1280x800 screen.

![Blood OS starting up, opening into the artery, moving windows, playing a song, diving down the artery and turning a 3D heart](docs/tour.webp)

## Try it

The liquid, the artery and the heart also run in your browser, at [ferjani.dev/blood-os](https://ferjani.dev/blood-os).

For the whole system, download `bloodos.zip` from the [latest release](https://github.com/rezk2ll/blood-os/releases/latest). It holds a disk image that is ready to boot. You need QEMU and a CPU with AVX2.

```sh
unzip bloodos.zip
qemu-system-x86_64 -accel kvm -m 1G -cpu max -smp 4 -vga none -device VGA,vgamem_mb=32 \
  -drive file=bloodos.img,format=raw,if=ide -nic user,model=e1000 -device AC97
```

Give it as many cores as you can spare with `-smp`, since the CPU does all the drawing.

## Build it

You need an x86-64 Linux machine with AVX2, [Blood 0.0.22](https://github.com/anomalyco/blood), clang and lld 18, and QEMU.

```sh
git clone https://github.com/rezk2ll/blood-os
cd blood-os
blood pkg fetch
blood run forge -- run
```

This builds `build/bloodos.img` and boots it in a window. If Blood does not find your clang, point `BLOOD_CC` at it.

Your files live in that image and survive a rebuild. To carry some in or out, shut the machine down first (this needs `qemu-io`, from the `qemu-utils` package):

```sh
blood run forge -- put photo.jpg notes --to /home/mine
blood run forge -- get mine/notes
```

## What is in it

- `terminal`: pipes, redirects, globs, scripts and tab completion. `help` lists the commands.
- `browser`: https, pictures, forms, cookies, bookmarks and downloads, on its own TCP stack. Press `F` to follow a site, and its news shows up on the start page.
- `editor`: undo, find, and a page view for Markdown on `Ctrl+P`.
- `files`: previews, copy and paste, and a trash you can undo from.
- `pictures`: PNG, JPEG, GIF, SVG, WebP, BMP and QOI. Any of them can be the wallpaper. It also opens STL and OBJ models in 3D. Try `open models/heart.stl`.
- `music`: MP3 and WAV, with liquid that moves to the sound. The wallpaper joins in.
- `planner`: a calendar with reminders. `plan friday 9:30 call home` and `remind 10m tea` work from the terminal too.
- `lua`: write a program in the editor and run it in a window, with drawing and sound. It starts again each time you save. `/home/programs/guide.md` lists what it can call.
- `dive`: a game in 3D. You swim down an artery and catch red cells, and the white ones come after you.
- `drums`, `bath` and `leech`: a drum machine, a tank to pour blood into, and a snake that drinks.
- `vitals`: frame times, memory, disk and network, next to a 3D heart that beats faster when the machine works harder. Drag it to turn it.
- `settings`: sound, keyboard, time zone, wallpaper and screen size.

Windows come back after a restart, and the filesystem survives a power cut in the middle of a write. Leave the machine alone and the wallpaper turns into a clock.

The artery leans after the mouse, and a click makes the heart jump. `set wallpaper flowing` brings back the liquid, which you can splash and pull.

Try `spell` with a word, `moon`, and `crash`. The rest is hidden, and you have to find it.

![The desktop, with the terminal, the music player and the vitals open](docs/desktop.webp)

## Keys

- `Super` opens the tools. Type a tool, a file name or a sum.
- `Super` with an arrow puts a window on half the screen, fills the screen with it, or puts it back.
- `Super` with `T`, `E` or `B` opens a terminal, the files or the browser. `Super+Q` closes a window, `Super+D` clears the desktop.
- `Alt+Tab` switches windows, `F11` fills the screen, `F8` plays or pauses, `F9` and `F10` change the volume, `Print Screen` saves a picture.
- `Ctrl` with `+` or `-` makes text larger or smaller.
- `Ctrl+R` searches past commands in the terminal. `Ctrl+L` goes to the address bar in the browser.

`/home/notes/keys.md` has the full list.

## How it fits together

`forge` runs on your machine. It is the assembler, the build script and the image tool. The kernel is a Blood static library, linked to the boot sector and the CPU instructions that `forge` emits.

What does not touch hardware is a package of its own, tested on your machine:

- on screen: `draw` (shapes, light, text), `pool` (the liquid), `eye` (pictures), `page` (HTML, Markdown and news feeds)
- files and input: `vein` (the filesystem), `pen` (editing), `hand` (keyboard layouts)
- the rest: `shell`, `script` (Lua), `sound`, `song` (MP3 and WAV), `net`
- outside the system: `web` (the liquid, the artery and the heart, built for the browser)

Everything shares one address space. Blood checks bounds and ownership, and that is all the isolation there is.

## What it does not do

- Real hardware. It has only run in QEMU, with a legacy BIOS, an IDE disk, an AC97 sound card and an Intel e1000 network card.
- 60 frames per second everywhere. In full HD with four windows open, it dropped to between 30 and 45 while being filmed.
- Secrets. `https` uses Blood's `tls` package, which nobody has audited. Do not type a password you care about into it. Cookies sit unencrypted in the disk image, and `cookies forget all` removes them. It speaks TLS 1.3 only, so some older sites refuse it.
- Scripts and styles in the browser. You get the text, the links, the pictures and the forms.

## License

[MIT](LICENSE), and so are Artery and Bloodbath, the two tracks in `/home/music`. The liquid is modelled on the one on the Blood website ([NOTICE](NOTICE)). The fonts, Anton and OpenMono, are under the SIL Open Font License, and two more fill in the letters those lack: DejaVu Sans Mono, under the [Bitstream Vera license](assets/fonts/DejaVu-LICENSE.txt), and Droid Sans Fallback for Chinese and Japanese, under [Apache 2.0](assets/fonts/Droid-LICENSE.txt). The certificates in `assets/certs` come from Mozilla, under the [MPL 2.0](https://www.mozilla.org/en-US/MPL/2.0/).
