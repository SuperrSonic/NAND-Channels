# Homebrew with NAND Title Support

This contains sources for various emulators that can be compiled to run directly from a Wii channel without needing to keep an additional storage connected. It runs entirely from the NAND.

The point of this project is to show off an unusual game from the Wii Menu without relying on the limitations of forwarders.

There is no size limit but under 40 MB is probably the best you should aim for to keep things manageable.

# Supported Homebrew
* RetroArch
* mGBA
* WiiSX
* RSDK

# Options
* A lot of these contain more straightforward settings.
* 240p is handled automatically, just like VC titles work.
* Some settings can be hex-edited: volume, states, suspend, etc.

# Sailor Moon Arcade
* A tiny FBAlpha build that adds hacks for this game.
* You can freeze the timer.
* You can select the Special Attack you want.

The blank WAD is available, replace the 02.app with the ROM, CRC32 = DF2F62DF
If the ROM isn't correct, it may refuse to start or the hacks may break.


# Final Fantasy IV Advance
* Uses GPSP.
* European ROM.
* Uses a single stream for BGM that plays in pseudo 3D scenes.
* Includes the HQ mixer from the sound restoration hack.
* I copied all Wii U VC flashing changes, mostly untested.
* BPS patch, after patching it, you can zip it with the name rom.gba for the blank channel.

# WiiSX Quantum
* Based on Titanium, which is based on [PCSXGC](https://github.com/emukidid/pcsxgc)
* Defaults to the area scaler from [emGBA](https://github.com/extremscorner/emgba)
* Only a handful of games will compress enough.
* Fork https://github.com/SuperrSonic/WiiSX-Quantum

# RSDK
This one is a bit difficult to share. Basically, even with scripts I still need to provide some modified assets for it to truly shrink, so I opted for a patch file.

# Video

[![Video backstory](https://img.youtube.com/vi/JRlB5I3QBcE/maxresdefault.jpg)](https://www.youtube.com/watch?v=JRlB5I3QBcE)


# Building
You can take one of the ELF files here and hex edit it to change save icon, title, description, etc. Use the Sonic Robo Blast example to build a different game.

Further instructions will be written later.

# Known Issues
Enabling suspend with PicoDrive seems to fail.
