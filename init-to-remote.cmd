@echo off
REM Initialize this folder as a Git repo, commit, and set remote to dartyourt/COWayangAI
SET REMOTE_URL=https://github.com/dartyourt/COWayangAI.git

REM Move to the script directory
pushd "%~dp0"

if not exist .git (
  echo Initializing git repository...
  git init
  git add .
  REM Use temporary user config for this single commit (no global change)
  git -c user.email="dev@local" -c user.name="CoWayangAI" commit -m "Initial commit: wayangai skeleton"
  git branch -M main
  git remote add origin %REMOTE_URL%
  echo Remote origin set to %REMOTE_URL%
) else (
  echo Git repository already initialized
  echo Resetting origin remote to %REMOTE_URL%...
  git remote remove origin 2>nul
  git remote add origin %REMOTE_URL%
)

popd

echo Complete.

pause
