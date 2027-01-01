# gsh
Gambas Shell, an interactive shell and scripter that mixes Gambas code and Linux command lines.

### Current release 1.8.5
[Release page](https://github.com/justlostintime/gsh/releases/tag/v1.8.5): AppImage, Ubuntu and Debian packages and the
GambasShell-gsh-1.8 manual (pdf). Packages for Arch Linux, Fedora, Mageia, openSUSE and Slackware are in the
[PPA](https://github.com/justlostintime/ppa). The packages need Gambas 3.22 or later.

### Highlights of 1.8
- **AppImage that runs without Gambas installed**: it contains the Gambas runtime, the SharedMem and Scripter libraries,
  readline, less and dash. Tested on Ubuntu 22.04, 24.04 and 26.04, Debian 13, Fedora 44, Mageia 9, Arch Linux,
  openSUSE Leap 15.6 and Tumbleweed, and Slackware 15.0
- **Highlighting as you type**: Gambas code and command lines are coloured while they are typed, each `:;` part with its
  own highlighter. On by default, `$usehighlight = false` turns it off for a session
- **bash style parameters**: `$0`, `$1..$n`, `$#`, `$*`, `$@` work as in bash, `$!` is the process id of the last background job
- **Here documents** (`<<`) are supported
- **Background jobs** are compiled by gb.scripter and run directly, gbs3 is no longer used; `kill $!` also stops the
  command the job started, `jobs` records and shows every background job
- **Compiled scripts** start with `#!/usr/bin/env -S gsh -u --`
- **`&|`, `&|>` and `&|<`** pipe stdout and stderr together; a misplaced pipe, `&&` or `||` gives a clear error
- **Private variables**: `$path` is private to each gsh session and its children, `$pwd` to each process
- **Faster**: quicker variable access, shorter JIT compile times, robust locking in the shared memory library
- **Desktop integration**: `.gsh` files have their own MIME type, opening one from a file manager runs it in a terminal
- **Help** pages are converted to text by the new `htmltotext` sub, html2text is no longer needed
- **rpm packages** work on Fedora, Mageia and openSUSE
- **Version 1.8 manual**: help, man page, wiki and the pdf manual are up to date
- 1.8.5 package revision 3: the `donut` sub is faster, adapts to the terminal size and shifts colour
- 1.8.5 package revision 4: block endings typed at the prompt are redrawn at the indent of the block they close
- 1.8.5 package revision 5: no blank line after a block ending; after upgrading from an older version, `update` turns highlighting as you type on
- 1.8.5 package revision 6: resizing the window while highlighting as you type no longer draws a second prompt on the same line
- 1.8.5 package revision 7: `varwatch` redraws the whole screen at the new size when the terminal is resized; the manual documents it
- 1.8.5 package revision 8: programs started from gsh, such as varwatch and htop, follow a resize of the terminal: LINES and COLUMNS are no longer exported; `help` lets you pick a match with the arrow keys; `list`, `lsubs` and `lclass` print indented code; highlighting uses the terminal's colours; `varwatch_gui` shows the shared variables in a window; killing a script started by `gsh -u` ends the script too
- 1.8.5 package revision 9: `varwatch_tray` opens `varwatch_gui` from an icon in the desktop panel and starts at login; `varwatch` and `varwatch_gui` work before any gsh runs, they make the segment from gsh's image
- 1.8.5 package revision 10: the `varwatch_tray` right click menu shows in the desktop panel
- 1.8.5 package revision 11: `varwatch_gui` adds, edits and frees variables, keeping their types; gsh's own variables cannot be removed
- 1.8.5 package revision 12: compiled programs are cached in `~/.cache/gambas3/gb.scripter` and reused in later sessions, so lines, scripts and gsh's startup are compiled once (westwood-gb-scripter 3.22.5); compiled subs and classes are cached the same way in `~/.cache/gambas3/gsh`
- 1.8.5 package revision 13: `donut_gui` draws the spinning donut in a window, with smooth lighting, following the window size
- 1.8.5 package revision 14: westwood-sharedmem 3.25.0 and westwood-gb-scripter 3.22.6: programs cached before a library upgrade are compiled again instead of failing, and a program can use both the sharedmem and the shmmem library
- 1.8.5 package revision 15: `gsh -S` gives the session a private copy of the shared memory, loaded from the image and never saved, shared by its lines, blocks, subs in pipes and runvar
- 1.8.5 package revision 16: bundles westwood-shmmem 2.4.2, the notify fix: a process that ended or closed its segment no longer leaves "the list was freed" errors or a notify queue growing unread
- 1.8.5 package revision 17: `gsh -u`, the first line of compiled scripts, sleeps until the script ends; before, it woke 10 times a second as long as the script ran
- 1.8.5 package revision 18: `playground` gets its examples and their index from [their own repository](https://github.com/justlostintime/gambas-playground-examples), where all of them are collected; without a connection it uses the saved index
- 1.8.5 package revision 19: `restart` and `update` work in the AppImage, and its Gambas compiles Fast code with the included TinyCC, so no C compiler is needed
- 1.8.5 package revision 20: with the AppImage on a computer where gsh is also installed, your own subs, classes and structs are used by `lany`, `clearsubs` and `update`; before, those of the installed gsh hid them, and `update` asked to save subs that had not changed
- 1.8.5 package revision 21: a line that starts with your own sub is a command line when it has a pipe or a redirect, `mysub a 2>&1 | cat` or `mysub > file`; the `!` in front is no longer needed. Put `|`, `<` and `>` in quotes or brackets when they belong to an argument. `cd` with a pipe or a redirect is now a clear error, because it could not change the directory; pipes no longer hang when a command ends very quickly; before, the next command sometimes waited for ever for the end of its input, mostly on a busy computer; error messages are no longer cut in two by the normal output with `2>&1`, `&|`, `&|>` and `&|<`, both arrive in the order they were written; `./command` works after `&|`, `&|>` and `&|<`
- 1.8.5 package revision 22: the manual has the new address of the package repository, https://justlostintime.github.io/ppa/ubuntu; the old one keeps working
- 1.8.5 package revision 23: gsh bundles westwood-shmmem 2.4.3: a program that fails, or closes its segment while it holds the lock, no longer leaves the shared memory locked for the others; no variable is lost when names collide; programs using the same queue or list at once no longer block each other; the first save makes `~/vars`. Log out and in after the update
- 1.8.5 package revision 26: your own aliases have a file, `~/.gsh_alias`, and those of gsh are in `gsh_alias`, no longer in `profile.gsh`; scripts no longer print the profile message on a new installation; `$editor` is `nano` or `vi` again where `kwrite` is not installed
- 1.8.5 package revision 27: `Export` inside a class of a script exports that class (westwood-gb-scripter 3.22.8); `playground` stops when its input has ended
- 1.8.5 package revision 29: `gsh -g` makes the errors of a running script name the script and its line, in its subs too; `Main` in a `Module` block of a compiled script works again (westwood-gb-scripter 3.22.9)
- 1.8.5 package revision 31: pipes no longer hang with long texts (`lsclasses | less`), `yes | head -1` ends by itself, Ctrl-C stops `yes | cat`; `lshm` no longer crashes (westwood-sharedmem 3.25.1: end all gsh sessions after the update)
- 1.8.5 package revision 36: gsh finds its libraries by name, no longer by full path; on Fedora, openSUSE and Mageia they are installed where Gambas looks for them. There, remove the separate packages westwood-sharedmem and westwood-gb-scripter before the update: they contain the same files
- 1.8.5 package revision 35: gsh bundles westwood-shmmem 2.4.4 and the second build of westwood-sharedmem 3.25.1: shared memory holds texts of any length, and a program can watch a memory without counting as its user; the packages bring what `varwatch` needs in the terminal (gambas3-gb-ncurses), and on Fedora gcc for Gambas's JIT compiler. Log out and in after the update
- 1.8.5 package revision 25: programs that use shared memory, among them most of the gsh desktop, start again on systems with gcc 14 or later, such as Linux Mint 27
- 1.8.5 package revision 24: `donut_gl` draws the donut of `donut_gui` with the graphics card, at about 60 frames per second with little work for the processor; compile errors name the script and its own line, `script:12: message`, also in the subs, classes and structs of a script; `mcp_gambas` lets an AI program check, look up and run Gambas code; `mcp_desktop` is an example of a small MCP server written in gsh

See [What's New](https://github.com/justlostintime/GambasShell/wiki/What's-New) for the details.

### Install from the PPA (Ubuntu/Debian)
```
sudo -i
curl -s --compressed "https://justlostintime.github.io/ppa/ubuntu/KEY.gpg" | gpg --dearmor > /etc/apt/trusted.gpg.d/westwood-archive-key.gpg
sudo curl -s --compressed -o /etc/apt/sources.list.d/gsh.list "https://justlostintime.github.io/ppa/ubuntu/gsh.list"
sudo apt update
sudo apt install gsh
```

### Try the AppImage
```
curl -LO https://github.com/justlostintime/gsh/releases/download/v1.8.5/gsh-1.8.5-x86_64.AppImage
chmod +x gsh-1.8.5-x86_64.AppImage
./gsh-1.8.5-x86_64.AppImage
```
If FUSE is not installed, run it with `APPIMAGE_EXTRACT_AND_RUN=1 ./gsh-1.8.5-x86_64.AppImage`.
Install a package to make gsh your login shell.

### Libraries
gb.scripter and sharedmem are built into gsh and do not need to be installed separately. The gsh package contains the
same library files as the separate westwood-* packages in the PPA: install gsh or the library packages, not both.

### Documentation
[Gambas Shell Documentation](https://github.com/justlostintime/GambasShell/wiki)

### What's New
[What's new with this release](https://github.com/justlostintime/GambasShell/wiki/What's-New)

## License

Copyright (C) Brian G

gsh is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License
as published by the Free Software Foundation, either version 2 of the License, or (at your option) any later
version. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied
warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the [GNU General Public License](LICENSE).
