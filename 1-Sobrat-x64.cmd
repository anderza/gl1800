@echo off
setlocal EnableExtensions DisableDelayedExpansion
chcp 866 >nul
pushd "%~dp0" || exit /b 1
echo Goldwing GL1800 Manual - x64
if exist "GL1800-1.1-x64.exe" goto exists
if exist "GL1800-1.1-x64.exe.tmp" goto problem
if not exist "GL1800-1.1-x64.exe.001" goto missing
for %%G in ("GL1800-1.1-x64.exe.001") do if not "%%~zG"=="44000000" goto missing
if not exist "GL1800-1.1-x64.exe.002" goto missing
for %%G in ("GL1800-1.1-x64.exe.002") do if not "%%~zG"=="44000000" goto missing
if not exist "GL1800-1.1-x64.exe.003" goto missing
for %%G in ("GL1800-1.1-x64.exe.003") do if not "%%~zG"=="44000000" goto missing
if not exist "GL1800-1.1-x64.exe.004" goto missing
for %%G in ("GL1800-1.1-x64.exe.004") do if not "%%~zG"=="44000000" goto missing
if not exist "GL1800-1.1-x64.exe.005" goto missing
for %%G in ("GL1800-1.1-x64.exe.005") do if not "%%~zG"=="36544605" goto missing
echo Собираю установщик...
copy /b "GL1800-1.1-x64.exe.001"+"GL1800-1.1-x64.exe.002"+"GL1800-1.1-x64.exe.003"+"GL1800-1.1-x64.exe.004"+"GL1800-1.1-x64.exe.005" "GL1800-1.1-x64.exe.tmp" >nul
if errorlevel 1 goto problem
for %%G in ("GL1800-1.1-x64.exe.tmp") do if not "%%~zG"=="212544605" goto problem
ren "GL1800-1.1-x64.exe.tmp" "GL1800-1.1-x64.exe"
if errorlevel 1 goto problem
echo Готово. Запустите GL1800-1.1-x64.exe из этой папки.
goto done
:exists
echo Файл GL1800-1.1-x64.exe уже существует. Замена отменена.
goto done
:missing
echo Скачайте все части в одну папку и распакуйте ZIP полностью.
echo Проверьте имена и размеры файлов.
goto fail
:problem
echo Не удалось собрать установщик. Проверьте свободное место.
echo Повторите попытку в новой папке.
:fail
popd
pause
exit /b 1
:done
popd
pause
exit /b 0
