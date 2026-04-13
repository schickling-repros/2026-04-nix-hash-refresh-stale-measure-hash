# nix-hash-refresh stale success-path hash

This repo reproduces the `nix-hash-refresh --measure-hash` success-path bug from [dotfiles issue #627](https://github.com/schickling/dotfiles/issues/627).

The bug is that the success path returns the hash already recorded in the source file, instead of an authoritative fixed-output hash.

## Reproduction

```bash
bash repro.sh
```

## Expected

The success path should report the authoritative hash, not the recorded one.

## Actual

The script prints both values and shows that the success path returns the stale recorded hash.

## Related Issue

https://github.com/schickling/dotfiles/issues/627
