@echo off

for /D %%d in (Data/SoundFX/*) do (
    for %%f in (Data/SoundFX/%%d/*.wav) do (
        echo %%d/%%f
        ffprobe -loglevel warning -hide_banner "Data/SoundFX/%%d/%%f"
        
        :: Create the output directory if it does not exist
        if not exist "../Data-Mod/Data/SoundFX/%%d" mkdir "../Data-Mod/Data/SoundFX/%%d"
        
        ffmpeg -y -loglevel warning -i "Data/SoundFX/%%d/%%f" -c:a libvorbis -b:a 17k -ac 1 -map_metadata -1 "../Data-Mod/Data/SoundFX/%%d/%%~nf.ogg"
    )
)
