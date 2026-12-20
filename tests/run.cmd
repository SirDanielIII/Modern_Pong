@echo off
setlocal
rem Requires a JDK on PATH. Pass the Processing installation and sketchbook folders.
rem Example: tests\run.cmd "C:\Processing" "C:\Documents\Processing"
if "%~2"=="" (
  echo Usage: tests\run.cmd ProcessingFolder SketchbookFolder
  exit /b 1
)
for %%D in ("%~dp0..") do set "sketch=%%~fD"
set "build=%TEMP%\ModernPong-%RANDOM%-%RANDOM%"
set "libs=%build%;%~f1\core\library\*;%~f2\libraries\minim\library\*"

"%~f1\processing-java.exe" "--sketch=%sketch%" "--output=%build%" --build || exit /b 1
javac -proc:none -classpath "%libs%" -d "%build%" "%~dp0CollisionTest.java" "%~dp0PauseMenuTest.java" || exit /b 1
java -Djava.awt.headless=true -classpath "%libs%" CollisionTest || exit /b 1
java -Djava.awt.headless=true -classpath "%libs%" PauseMenuTest "%sketch%\data" || exit /b 1
