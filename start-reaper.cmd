@echo off
setlocal
pushd "%~dp0" || exit /b 1
where npm.cmd >nul 2>nul
if errorlevel 1 (
  echo Install a supported version of Node.js with npm before starting REAPER.
  popd
  exit /b 1
)
if not exist "node_modules\.bin\vite.cmd" (
  call npm.cmd ci
  if errorlevel 1 (
    popd
    exit /b 1
  )
)
call npm.cmd run dev
set "REAPER_EXIT_CODE=%errorlevel%"
popd
exit /b %REAPER_EXIT_CODE%
