# Contributing

Bug reports and pull requests are welcome. For something big, open an issue first so we can talk about it.

## Before you send a change

```sh
blood check
blood test draw     # or whichever package you touched
blood run forge -- run
```

CI runs the checks and every test, then boots the image and waits for the desktop to come up.

## A few habits

- Code that does not need hardware goes in its own package with tests, not in `kernel`.
- Anything read from the network or the disk can be damaged or hostile. Parsers get a test that feeds them garbage.
- Comments say why, not what.
- One feature per commit.
- No other languages. If something needs assembly, it goes through the assembler in `forge`.
