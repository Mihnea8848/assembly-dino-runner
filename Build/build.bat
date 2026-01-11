:: This builds and runs the DOSBox environment for the game.

@echo off
:: CONFIGURATION
SET DOSBOX_PATH=C:\Program Files (x86)\DOSBox-0.74-3\DOSBox.exe
SET GAME_DIR=E:\FACULTY\3RD-YEAR\COMPUTER-ARCHITECTURE\Project\Build
SET GAME_NAME=main.exe

:: LAUNCH COMMAND
"%DOSBOX_PATH%" -c "mount c \"%GAME_DIR%\"" -c "c:" -c "cycles max" -c "%GAME_NAME%"