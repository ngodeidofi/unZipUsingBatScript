@echo off

rem Get the directory of the current script
set "script_dir=%~dp0"

rem Specify the source directory relative to the script directory
set "source_dir=.\"

rem Specify the destination directory relative to the script directory
set "dest_dir=.\Files"

rem Create the destination directory if it doesn't exist
if not exist "%dest_dir%" mkdir "%dest_dir%"

rem Loop through all ZIP files in the source directory
for %%a in ("%script_dir%\%source_dir%\*.zip") do (
    rem Extract the ZIP file to the destination directory
    "C:\Program Files\7-Zip\7z.exe" x "%%a" -o"%script_dir%\%dest_dir%"
)

echo Unzipping completed.

pause
