echo OFF

set DATA_OG=./Data-rsdk/Data-Original
set DATA_SML=./Data-rsdk/Data-Small

rem Windows bad bottom text
set DATA_OG_W=.\Data-rsdk\Data-Original
set DATA_SML_W=.\Data-rsdk\Data-Small

set FF_CMN_FLAGS= -loglevel error -hide_banner -y

echo ##### Unpacking the Data.rsdk
    25MB-Tools\RSDKv5U_Toolkit\RSDKv5Extract.exe ./Data-rsdk/Data.rsdk ^
                                                 ./25MB-Tools/RSDKv5U_Toolkit/rsdk_files_list.txt ^
                                                 %DATA_OG%
                                             
echo ##### Creating the Data working directory
    xcopy %DATA_OG_W%\ %DATA_SML_W%\ /E /Y /Q
	rmdir /S /Q %DATA_SML_W%\Data\Shaders
    rmdir /S /Q %DATA_SML_W%\Data\SoundFX
    mkdir %DATA_SML_W%\Data\SoundFX
    rmdir /S /Q %DATA_SML_W%\Data\Music
    mkdir %DATA_SML_W%\Data\Music
    rmdir /S /Q %DATA_SML_W%\Data\Video

del "%DATA_OG%\Data\Meshes\Special\EmeraldBlue.bin"
del "%DATA_OG%\Data\Meshes\Special\EmeraldCyan.bin"
del "%DATA_OG%\Data\Meshes\Special\EmeraldGrey.bin"
del "%DATA_OG%\Data\Meshes\Special\EmeraldPurple.bin"
del "%DATA_OG%\Data\Meshes\Special\EmeraldRed.bin"
del "%DATA_OG%\Data\Meshes\Special\EmeraldYellow.bin"

del "%DATA_OG%\Data\SoundFX\VO\Three.wav"
del "%DATA_OG%\Data\SoundFX\VO\Two.wav"
del "%DATA_OG%\Data\SoundFX\VO\One.wav"
del "%DATA_OG%\Data\SoundFX\VO\Go.wav"
del "%DATA_OG%\Data\SoundFX\VO\Goal.wav"
del "%DATA_OG%\Data\SoundFX\VO\SonicWins.wav"
del "%DATA_OG%\Data\SoundFX\VO\TailsWins.wav"
del "%DATA_OG%\Data\SoundFX\VO\KnuxWins.wav"
del "%DATA_OG%\Data\SoundFX\VO\NewRecordTop.wav"
del "%DATA_OG%\Data\SoundFX\VO\NewRecordMid.wav"
del "%DATA_OG%\Data\SoundFX\VO\Sonic.wav"
del "%DATA_OG%\Data\SoundFX\VO\Tails.wav"
del "%DATA_OG%\Data\SoundFX\VO\Knuckles.wav"
del "%DATA_OG%\Data\SoundFX\VO\Mighty.wav"
del "%DATA_OG%\Data\SoundFX\VO\Ray.wav"
del "%DATA_OG%\Data\SoundFX\VO\TheWinnerIs.wav"
del "%DATA_OG%\Data\SoundFX\VO\Player1.wav"
del "%DATA_OG%\Data\SoundFX\VO\Player2.wav"
del "%DATA_OG%\Data\SoundFX\VO\Player3.wav"
del "%DATA_OG%\Data\SoundFX\VO\Player4.wav"
del "%DATA_OG%\Data\SoundFX\VO\ItsADraw.wav"
del "%DATA_OG%\Data\SoundFX\VO\ItsADraw_Set.wav"
del "%DATA_OG%\Data\SoundFX\VO\MightyWins.wav"
del "%DATA_OG%\Data\SoundFX\VO\RayWins.wav"

del "%DATA_OG%\Data\Music\IntroHP.ogg"
del "%DATA_OG%\Data\Music\IntroTee.ogg"
del "%DATA_OG%\Data\Music\GoodEnd.ogg"
del "%DATA_OG%\Data\Music\BadEnd.ogg"
del "%DATA_OG%\Data\Music\TrueEnd.ogg"

del "%DATA_OG%\Data\Strings\StringsFR.txt"
del "%DATA_OG%\Data\Strings\StringsGE.txt"
del "%DATA_OG%\Data\Strings\StringsIT.txt"
del "%DATA_OG%\Data\Strings\StringsJP.txt"
del "%DATA_OG%\Data\Strings\StringsKO.txt"
del "%DATA_OG%\Data\Strings\StringsSC.txt"
del "%DATA_OG%\Data\Strings\StringsSP.txt"
del "%DATA_OG%\Data\Strings\StringsTC.txt"

copy /Y "25MB-Tools\Controllers.gif" "%DATA_OG%\Data\Sprites\UI\Controllers.gif"

copy "25MB-Tools\UFOSpecial.ogg" "%DATA_OG%\Data\Music\UFOSpecial.ogg"

copy /Y "25MB-Tools\Credits.txt" "%DATA_OG%\Data\Strings\Credits.txt"

#echo ##### Compressing Images
#ffmpeg %FF_CMN_FLAGS% -i %DATA_OG%/Data/Images/TrueEnd.png ^
#       -filter_complex "palettegen=max_colors=48[pl],[0:v][pl]paletteuse=dither=sierra3:new=1" -pix_fmt rgb24 ^
#       %DATA_SML%/Data/Images/TrueEnd.png
       


echo ##### Converting Music to Vorbis
    for %%f in (%DATA_OG%/Data/Music/*.ogg) do (
        ffmpeg %FF_CMN_FLAGS% -i %DATA_OG%/Data/Music/%%f %DATA_SML%/Data/Music/%%~nf.wav
        #25MB-Tools\stereo2monophase %DATA_SML%/Data/Music/%%~nf.wav 0.5 0.6
        
        #ffmpeg -y -i %DATA_SML%/Data/Music/%%~nf_mono.wav -c:a libvorbis -ac 1 -b:a 32k -map_metadata -1 %DATA_SML%/Data/Music/%%~nf.ogg
        ffmpeg -y -i %DATA_SML%/Data/Music/%%~nf.wav -c:a libvorbis -ac 1 -b:a 32k -map_metadata -1 %DATA_SML%/Data/Music/%%~nf.ogg
        
        del %DATA_SML_W%\Data\Music\%%~nf.wav
        #del %DATA_SML_W%\Data\Music\%%~nf_mono.wav
    )

del "%DATA_SML_W%\Data\SoundFX\VO\Three.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Two.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\One.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Go.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Goal.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\SonicWins.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\TailsWins.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\KnuxWins.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\NewRecordTop.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\NewRecordMid.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Sonic.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Tails.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Knuckles.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Mighty.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Ray.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\TheWinnerIs.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Player1.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Player2.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Player3.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\Player4.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\ItsADraw.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\ItsADraw_Set.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\MightyWins.wav"
del "%DATA_SML_W%\Data\SoundFX\VO\RayWins.wav"

# xcopy "%DATA_OG%\Data\SoundFX\" "%DATA_SML%\Data\SoundFX\" /E /I /Y

echo ##### Converting Sound Effects to Vorbis
    for /D %%d in (%DATA_OG%/Data/SoundFX/*) do (
        mkdir %DATA_SML_W%\Data\SoundFX\%%d
        for %%f in (%DATA_OG%/Data/SoundFX/%%d/*.wav) do (
            rem Some WAV files have wrong type of IEEE Float samples, but data is s16le
            ECHO F|xcopy %DATA_OG_W%\Data\SoundFX\%%d\%%f %DATA_SML_W%\Data\SoundFX\%%d\%%~nf_temp.wav
            25MB-Tools\fix_wav_header %DATA_SML%/Data/SoundFX/%%d/%%~nf_temp.wav
            
            ffmpeg -y -i %DATA_SML%/Data/SoundFX/%%d/%%~nf_temp.wav -c:a libvorbis -f ogg -b:a 32k -ac 1 -map_metadata -1 %DATA_SML%/Data/SoundFX/%%d/%%~nf.wav
            
            del %DATA_SML_W%\Data\SoundFX\%%d\%%~nf_temp.wav
        )
    )

del "%DATA_SML_W%\Data\Strings\StringsFR.txt"
del "%DATA_SML_W%\Data\Strings\StringsGE.txt"
del "%DATA_SML_W%\Data\Strings\StringsIT.txt"
del "%DATA_SML_W%\Data\Strings\StringsJP.txt"
del "%DATA_SML_W%\Data\Strings\StringsKO.txt"
del "%DATA_SML_W%\Data\Strings\StringsSC.txt"
del "%DATA_SML_W%\Data\Strings\StringsSP.txt"
del "%DATA_SML_W%\Data\Strings\StringsTC.txt"

del "%DATA_SML_W%\Data\Meshes\Special\EmeraldBlue.bin"
del "%DATA_SML_W%\Data\Meshes\Special\EmeraldCyan.bin"
del "%DATA_SML_W%\Data\Meshes\Special\EmeraldGrey.bin"
del "%DATA_SML_W%\Data\Meshes\Special\EmeraldPurple.bin"
del "%DATA_SML_W%\Data\Meshes\Special\EmeraldRed.bin"
del "%DATA_SML_W%\Data\Meshes\Special\EmeraldYellow.bin"

del "%DATA_SML_W%\Data\Sprites\Thanks\Decorations.bin"
del "%DATA_SML_W%\Data\Sprites\Thanks\Logos.gif"

del "%DATA_SML_W%\Data\Images\CESA.png"

xcopy "25MB-Tools\Credits.txt" "%DATA_SML_W%\Data\Strings\Credits.txt" /E /I /Y
xcopy "25MB-Tools\StringsEN.txt" "%DATA_SML_W%\Data\Strings\StringsEN.txt" /E /I /Y
xcopy "25MB-Tools\Logo.gif" "%DATA_SML_W%\Data\Sprites\Title\Logo.gif" /E /I /Y
xcopy "25MB-Tools\TrueEnd.png" "%DATA_SML_W%\Data\Images\TrueEnd.png" /E /I /Y

echo ##### Removing unused files
    del %DATA_SML_W%\Data\Stages\MMZ\Temp.gif
    del %DATA_SML_W%\Data\Sprites\TMZ1\Objects-Temp.gif
    del %DATA_SML_W%\Data\Sprites\PSZ2\Objects-Temp.gif
    del %DATA_SML_W%\Data\Sprites\PSZ2\Enemies-Temp.gif
    del %DATA_SML_W%\Data\Sprites\LRZ2\ObjectsTemp.gif
    del %DATA_SML_W%\Data\Sprites\LRZ1\Objects-Temp.gif
    del %DATA_SML_W%\Data\Sprites\UI\TextEN_old.bin
    del %DATA_SML_W%\Data\Sprites\UI\TextEN_old.gif
    del %DATA_SML_W%\Data\Sprites\UI\SaveSelect_old.gif
    del %DATA_SML_W%\Data\Sprites\UI\PauseEN_old.gif
    del %DATA_SML_W%\Data\Sprites\SSZ2\Kabasira_old.bin
    del %DATA_SML_W%\Data\Sprites\SSZ1\Kabasira_old.bin
    del "%DATA_SML_W%\Data\Sprites\PSZ2\Enemies - Old.gif"
    del %DATA_SML_W%\Data\Sprites\Global\ShieldsOld.bin
    del %DATA_SML_W%\Data\Sprites\Global\ShieldsOld.gif
    del %DATA_SML_W%\Data\Sprites\Title\Image1.png
    del %DATA_SML_W%\Data\Sprites\UI\Diorama_TMP.gif
    
echo ##### Making Mania English-Only
    del %DATA_SML_W%\Data\Sprites\UI\*FR.*
    del %DATA_SML_W%\Data\Sprites\UI\*GE.*
    del %DATA_SML_W%\Data\Sprites\UI\*IT.*
    del %DATA_SML_W%\Data\Sprites\UI\*JP.*
    del %DATA_SML_W%\Data\Sprites\UI\*KO.*
    del %DATA_SML_W%\Data\Sprites\UI\*SC.*
    del %DATA_SML_W%\Data\Sprites\UI\*SP.*
    del %DATA_SML_W%\Data\Sprites\UI\*TC.*
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsFR.bin
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsGE.bin
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsIT.bin
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsJP.bin
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsKO.bin
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsSC.bin
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsSP.bin
    copy %DATA_SML_W%\Data\Sprites\UI\HeadingsEN.bin %DATA_SML_W%\Data\Sprites\UI\HeadingsTC.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextFR.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextGE.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextIT.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextJP.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextKO.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextSC.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextSP.bin
    copy %DATA_SML_W%\Data\Sprites\UI\TextEN.bin %DATA_SML_W%\Data\Sprites\UI\TextTC.bin

echo ##### Packing the Data.rsdk
    25MB-Tools\RSDKv5U_Toolkit\RSDKv5Pack.exe ./Data-rsdk/Data-Small ^
                                              ./Data-rsdk/Data-Small.rsdk