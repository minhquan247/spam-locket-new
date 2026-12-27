@echo off
chcp 65001 >nul
python AZMEDIA-SpamLocket.py %*
if "%~1"=="" pause
