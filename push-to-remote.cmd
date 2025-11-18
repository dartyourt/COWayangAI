@echo off
REM Push this folder to the remote GitHub repository specified below.
REM Use Windows cmd or PowerShell to run this script.

SET REMOTE_URL=https://github.com/dartyourt/COWayangAI.git

REM Optional: set branch name here
SET BRANCH=main

REM Initialize git repo if not exists
if not exist .git (
  git init
  git add .
  git commit -m "Initial commit: wayangai skeleton"
  git branch -M %BRANCH%
  git remote add origin %REMOTE_URL%
) else (
  echo ".git exists — skipping repo init"
)

REM Ensure remote is set to the requested repo
git remote remove origin 2>nul
git remote add origin %REMOTE_URL%

REM Fetch remote and push
REM Use HTTP PAT token if required; example for cmd (do not hard-code personal tokens):
REM git push https://<USER>:<TOKEN>@github.com/dartyourt/COWayangAI.git %BRANCH%

REM Default: ask user to push normally (safer)
echo ----------------------------------------------
echo To push this folder to the remote repo, run:

echo git add .
echo git commit -m "Add wayangai skeleton"
echo git push -u origin %BRANCH%

echo If your repo requires a PAT for push, use:

echo git push https://<USERNAME>:<TOKEN>@github.com/dartyourt/COWayangAI.git %BRANCH%

echo ----------------------------------------------

pause
