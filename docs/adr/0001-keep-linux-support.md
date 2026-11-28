# 1. Keep Linux support

Date: 2026-11-28

## Status

Accepted

## Context

The dotfiles are used day to day on macOS, and the Linux branches in the old install scripts were untested. The 2026-11 architecture review recommended dropping Linux to remove repeated OS checks.

## Decision

Linux stays supported alongside macOS.

- The runner detects the OS once and exports `DOTFILES_OS` (`darwin` or `linux`). Topic scripts that don't apply return early.
- Packages come from Homebrew on both OSes. Casks and other macOS-only entries sit inside `if OS.mac?` in Brewfiles.
- zsh must be installed by hand on Linux before running `./install`.
- CI runs the smoke test on both macOS and Ubuntu, so Linux breakage shows up without a Linux machine.

## Consequences

Future reviews shouldn't suggest dropping Linux to simplify things. New topic scripts and shell files must work on both OSes or guard with `DOTFILES_OS` / `$OSTYPE`.
