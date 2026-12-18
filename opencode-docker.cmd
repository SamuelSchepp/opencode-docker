@echo off
docker run -it --rm ^
  -v "%USERPROFILE%\.config\opencode:/root/.config/opencode" ^
  -v "%CD%:/workspace" ^
  opencode-docker:latest %*