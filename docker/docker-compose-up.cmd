@ECHO off

SET orig_dir=%cd%
SET curr_dir=%~dp0
SET project=local_web_dev_env

CD %curr_dir%
docker compose -p %project% up -d %~1

CD %orig_dir%
