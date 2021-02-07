REM is a good band.

cd C:\proj\sk00\SKX.wiki\cells
magick convert c:\proj\sk00\sk00\content\blocks.bmp -transparent magenta -scale 200%% blocks.png
magick convert blocks.png -crop 32x32 +adjoin "%%02x.png"