@echo off
rem Sim2Shoe exhibit: opens two pages full screen in Microsoft Edge, one on each monitor.
rem
rem   start_screens.bat             simulation on the main screen, recorded data on the second screen
rem   start_screens.bat pipeline    simulation on the main screen, pipeline loop on the second screen
rem
rem Close a screen with Alt+F4.
rem SECOND_X is the left edge of the second monitor in pixels: 1920 when two Full HD screens stand side
rem by side, 2560 after a WQHD main screen, a negative value when the second screen is left of the main one.

setlocal
set "SECOND_X=1920"
set "RIGHT=recorded.html"
if /i "%~1"=="pipeline" set "RIGHT=pipeline.html"

set "HERE=%~dp0"
set "BASE=file:///%HERE:\=/%"

start "" msedge --kiosk "%BASE%index.html" --edge-kiosk-type=fullscreen --no-first-run --window-position=0,0 --user-data-dir="%TEMP%\sim2shoe-screen-1"
start "" msedge --kiosk "%BASE%%RIGHT%" --edge-kiosk-type=fullscreen --no-first-run --window-position=%SECOND_X%,0 --user-data-dir="%TEMP%\sim2shoe-screen-2"
endlocal
