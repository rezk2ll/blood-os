# Blood OS

[![ci](https://github.com/rezk2ll/blood-os/actions/workflows/ci.yml/badge.svg)](https://github.com/rezk2ll/blood-os/actions/workflows/ci.yml)

A desktop operating system written in [Blood](https://blood-lang.org). The boot sector, the assembler that produces it, the drivers, the font renderer and the web browser are all `.blood` files.

I tried this once before in assembly and it took far too long. Blood is a small language with no garbage collector, and it turned out to be happy without an operating system under it, so here is one on top of it.

![Blood OS booting, playing drums and opening its browser](docs/bloodos.webp)

## Run it

You need an x86-64 Linux machine with AVX2, [Blood 0.0.22](https://github.com/anomalyco/blood), clang and lld 18, and QEMU.

```sh
git clone https://github.com/rezk2ll/blood-os
cd blood-os
blood pkg fetch
blood run forge -- run
```

That builds `build/bloodos.img`, a raw disk image, and boots it in a QEMU window. `blood run forge` alone only builds. If Blood does not find your clang, point `BLOOD_CC` at it.

Files you save inside Blood OS live in the image and survive a rebuild. Delete the image to start clean.

While the machine is off you can carry files in and out of it. This needs `qemu-io`, from the `qemu-utils` package:

```sh
blood run forge -- put photo.jpg notes --to /home/mine
blood run forge -- ls mine
blood run forge -- get mine/notes
```

## What is in it

- A desktop with windows you can drag, resize, hide and tab through. Close one and it bleeds out over the wallpaper. The ones still open come back after a restart.
- A terminal with pipes, redirects, globs, scripts, tab completion and a calculator. Type `help`.
- A filesystem that keeps your files when the power is cut in the middle of a write.
- An editor, a file browser and a drum machine.
- A picture viewer for PNG, JPEG, GIF, SVG, WebP, BMP and QOI. Animations play, and any picture can be the wallpaper.
- A planner with a calendar and reminders. It keeps everything in `/home/planner.txt`, and `plan friday 9:30 call home` adds to it from the terminal.
- Two ways to waste time: `bath`, a tank to pour blood into, and `leech`, a snake that drinks.
- A network stack (ARP, DHCP, DNS, TCP, TLS, HTTP) and a web browser on top of it, with pictures, bookmarks and downloads. Type words instead of an address and it asks [DuckDuckGo](https://duckduckgo.com).
- Settings for the volume, the time zone, the wallpaper and the keyboard (US, UK, French or German, with dead keys). They live in `/home/settings.txt`.
- A moon that rises when you leave the desk alone, in tonight's phase.
- A crash screen that says what went wrong. Type `crash` to see it.

It also hides a few things. Its [parent website](https://blood-lang.org) does too.

![The first web page, in the Blood OS browser](docs/browser.png)

## Keys

- `Super` opens the tools. Start typing to filter them.
- `Super` with `Left` or `Right` gives a window half the screen, `Up` all of it, and `Down` puts it back or hides it. Dragging a window to an edge or a corner does the same.
- `Super` with `T`, `E` or `B` opens a terminal, the files or the browser. `Super+Q` closes a window and `Super+D` clears the desktop.
- `Alt+Tab` turns through windows, `Alt+F4` closes one, `F11` fills the screen.
- `F9` and `F10` turn the volume down and up.
- `Print Screen` keeps a picture of the screen in `/home/shots`.
- In the browser, `Ctrl+L` goes to the address bar, `Ctrl+F` finds a word, `Ctrl+D` keeps or forgets the page, and the left and right arrows go back and forward.
- In the terminal, `Ctrl+R` looks through past commands. Drag the mouse over text to mark it, then `Ctrl+C` copies it.
- In the files, `N` makes a file, `R` renames it, `Del` throws it in the trash and `Ctrl+Z` brings it back. `Ctrl` with `C`, `X` and `V` copies and moves.
- The editor has the usual ones: `Ctrl` with `S`, `Z`, `Y`, `C`, `X`, `V`, `A`, `F` to find and `G` to go to a line.

## How it fits together

`forge` runs on your machine and does everything a makefile, an assembler and an image tool would do. The kernel is an ordinary Blood static library with a small set of CPU instructions behind it.

```mermaid
flowchart LR
    subgraph host [your machine]
        forge[forge: assembler and image builder]
        lib[kernel as a static library]
        stubs[boot sector and CPU stubs]
        img[(bloodos.img)]
        forge --> stubs
        forge --> lib
        stubs --> img
        lib --> img
    end
    subgraph machine [Blood OS]
        boot[boot sector] --> long[long mode] --> kernel
        kernel --> desk[desktop and apps]
        kernel --> drivers[screen, keyboard, mouse, disk, sound, network]
    end
    img --> boot
```

The parts that do not touch hardware are separate packages, so their tests run on your machine:

- `draw`: canvases, shapes and TrueType text
- `eye`: pictures, on top of Blood's `image` and `svg` packages
- `vein`: the filesystem
- `shell`: the command language
- `sound`: the synthesizer
- `net`: the network protocols
- `page`: the HTML reader
- `pen`: selections, undo and search for the editor
- `hand`: keyboard layouts

Everything runs in one address space on one core, with no user mode. Blood checks bounds and ownership when it compiles and when it runs, and that is all the isolation there is.

## What it does not do

- Secrets. `https` comes from Blood's own `tls` package, which nobody has audited yet. It checks certificates, but do not trust it with a password. It speaks TLS 1.3 only, so some older sites refuse it.
- Scripts and styles in the browser. It shows the text of a page, its links and its pictures.
- Real hardware. It has only ever run in QEMU, with a legacy BIOS, an IDE disk, a PS/2 keyboard, an AC97 sound card and an Intel e1000 network card.

## License

[MIT](LICENSE). The fonts in `assets/fonts`, Anton and OpenMono, are under the SIL Open Font License. The certificates in `assets/certs` come from Mozilla's list, under the [MPL 2.0](https://www.mozilla.org/en-US/MPL/2.0/).
