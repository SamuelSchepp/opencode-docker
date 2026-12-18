@echo off
setlocal

rem In CI gibt es kein TTY, daher dort nur -i verwenden.
set "TTY_FLAGS=-it"
if defined CI set "TTY_FLAGS=-i"

docker run %TTY_FLAGS% --rm ^
  -v "%USERPROFILE%\.config\opencode:/root/.config/opencode" ^
  -v "%CD%:/workspace" ^
  -p 4096:4096 ^
  opencode-docker:latest %*
