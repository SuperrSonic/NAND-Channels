# Homebrew with NAND Title Support

This contains sources for various emulators that can be compiled to run directly from a Wii channel without needing to keep an additional storage connected. It runs entirely from the NAND.

The point of this project is to show off an unusual game from the Wii Menu without relying on the limitations of forwarders.

There is no size limit but under 40 MB is probably the best you should aim for to keep things manageable.

# Supported Programs

* RetroArch
* mGBA
* WiiSX
* RSDK decomp

# Options

* A lot of these contain more straightforward settings.
* 240p is handled automatically, just like VC titles work.
* Additional settings are configurable in the executable itself: volume, states, suspend, etc.

These extra settings can be found by looking for the string "GAME SETTINGS" they exist across all ELF files in the "Examples" folder. They are intended to be set once, that's why they're so hidden away and it saves having to write an additional file to the NAND.

# Sailor Moon Arcade

* A tiny FBAlpha build that adds hacks for this game.
* Only supports "sailormnu.zip"
* You can freeze the timer.
* You can select the Special Attack you want.

The blank WAD is available, replace the 02.app with the ROM, CRC32 = DF2F62DF
If the ROM isn't correct, it may refuse to start or the hacks may break.

# Final Fantasy IV Advance

* Using GPSP.
* European ROM.
* Uses a single stream for BGM that plays in pseudo 3D scenes.
* Includes the HQ mixer from the sound restoration hack.
* I copied all Wii U VC flashing changes, mostly untested.
* BPS patch, after patching it, you can zip it with the name rom.gba for the blank channel.

# mGBA

While mGBA is based on [d1bc394](https://github.com/mgba-emu/mgba/tree/d1bc394ca329527c11192aa806955381d2e30cd0) from 2022, I specifically skipped [this commit](https://github.com/mgba-emu/mgba/commit/6f4398a3b9e531f3397187863db587608eb0c63a) to improve speed when not using the BIOS. And I added [this](https://github.com/mgba-emu/mgba/commit/739d8421296e5ed64bdb570d9cc2192d9fbe40f3) to fix the inconsistent sound. I also added [this](https://github.com/mgba-emu/mgba/commit/eaee4228bad46a23f2f6805437d239d2b41e5373) to fix the vertical line issue in Sonic Advance 3, this breaks Hamtaro Ham-Ham Heartbreak but can be fixed with a romhack.

In terms of added settings, it's using the area scaler from [Enhanced mGBA](https://github.com/extremscorner/emgba), while mGBA for Wii already has a sharp bilinear option it still takes some speed away from games. I did struggle porting it so it has a small quirk, you can't mix it with the "interframe blend" option.

# WiiSX Quantum

* Based on Titanium, which is based on [PCSXGC](https://github.com/emukidid/pcsxgc)
* Defaults to the area scaler from [emGBA](https://github.com/extremscorner/emgba)
* Only a handful of games will compress enough.
* Source code [here](https://github.com/SuperrSonic/WiiSX-Quantum)

# RSDK

This uses the [Sonic Mania 25MB](https://github.com/ThisKwasior/Sonic-Mania-25MB) project to shrink the data.rsdk from 198 MB to 38 MB, enough for it to work well as a Wii channel. The difference between the 25MB version and mine is that I remove the videos, shaders, and use mono for music and Vorbis for sound effects. I also replace the meme-fueled "True End" image with a smaller file of Knuckles looking all cool 'n stuff.

See the building instructions below.

# Video

[![Video backstory](https://img.youtube.com/vi/JRlB5I3QBcE/maxresdefault.jpg)](https://www.youtube.com/watch?v=JRlB5I3QBcE)


# Building

You can take one of the ELF files here and hex edit it to change save icon, title, description, etc. Use the Sonic Robo Blast example to build a different game.

Use BrawlBox to change the "banner.tpl" file from the "Tools" folder, this file always has the same size (0x7280 bytes.) You can copy the first 8 bytes to locate the banner.tpl that's built into the ELF files, and overwrite that data with your modified banner.tpl file.

To find the save's title and description, read the ELF's filename to find out which game was used as an example, for "wiisx_prlr.elf" it's Power Rangers, so just search on the editor for this text and overwrite it, it's already designed with the text limit in mind, so you can write as much as it allows, always notice the start of the description, this text appears when you click on a savefile on the Wii Menu, use a space (0x20 followed by 00) if you don't want to use a description.

When using cores that run using RetroArch, the path of the ROM tries to look inside 02.app as a zip file, it specifies the filename of the ROM, so you must name your ROM like the path says, for example: rename virtuafighter.32x to "rom.32x" and then zip it, then rename it to "00000002.app" that way the emulator will look inside 02.app and look for "rom.32x" and successfully find it.

In the case of arcade games, RetroArch already knows zip files are the actual ROMs, so you just need to rename, for example "sailormnu.zip" to "00000002.app", but for different arcade games you still need compile it manually and look for the ROM's ID name and change it to 02.app, it's uh, tedious.

--

# Building "blanks"

The example folder contains "blanks," these files can be unpacked with a PC tool like ShowMiiWads, they are finished WADs but without the ROM, it's blank! You must provide your own ROM and rebuild the WAD.

The WADs that start with AGB_ use mGBA, these support the uncompressed ROM, zipped or 7zipped. Try zipped for best results, take your ROM, zip it, and name the file "00000002.app", now you can rebuild it.

WADs that start with other system names, like CGB, NGP, 32X, SCD, etc. are using RetroArch cores, these expect zipped files with the internal ROM file having the name: "rom.???" where the extension will mirror the system's name, so for Beetle Neo Geo Pocket it's "rom.ngp", for Gambatte GB Color games it's "rom.gbc", this was an oversight on my part, I used extensions supported by the core instead of sticking to the same extension for all cores. See the readme.txt in the examples folder for a list of used extensions for the blank files.

For PlayStation blanks, it expects a CHD file (only ZLIB or LZMA works) just rename it to "00000002.app" and rebuild.

For Sonic Mania, you must take your "data.rsdk" file from your installation folder, in my case it's the Epic Games version.
In the "Tools" folder there's a script to shrink this file, copy data.rsdk to the "Data-rsdk" folder and run "compress-data-rsdk.bat" ffmpeg must be in the system path (or the folder with the script) so it can process the sound files. It should take a few minutes, once it's done you should find "Data-Small.rsdk", this version should be around 38 MB. Rename the file to "00000002.app" and rebuild the WAD.

Always test on Dolphin to save time, but note that WiiSX won't boot in the current builds and that some apps may perform slower on Dolphin than a real Wii.

# Known Issues
Enabling "suspend" in PicoDrive seems to fail when loading.
