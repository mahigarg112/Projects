@echo off
title S.A.N.S.K.A.R Desktop App
color 0A
echo.
echo  =====================================================
echo    S.A.N.S.K.A.R - Safe Learning Desktop App
echo  =====================================================
echo.
cd /d "%~dp0"
echo Folder: %CD%
echo.

java -version >nul 2>&1
if errorlevel 1 ( echo [ERROR] Java not found! & pause & exit )
echo [OK] Java found

set JAR=
for %%f in (lib\*.jar) do set JAR=%%f
if "%JAR%"=="" ( echo [ERROR] No JAR found in lib\ folder! & pause & exit )
echo [OK] JAR: %JAR%

echo.
echo Cleaning old class files...

:: Step 1 — delete every .class file one by one (handles locked files better than rmdir)
for /r out %%f in (*.class) do (
    del /f /q "%%f" >nul 2>&1
)

:: Step 2 — now remove the empty out folder and recreate it
if exist out rmdir /s /q out >nul 2>&1
timeout /t 2 /nobreak >nul
mkdir out

echo [OK] Clean done.
echo.

echo [1] Compiling util...
javac -encoding UTF-8 -cp "%JAR%" -d out util\AppTheme.java util\DatabaseUtil.java util\PasswordUtil.java util\FlagIconFactory.java
if errorlevel 1 ( echo FAILED util & pause & exit )

echo [2] Compiling model...
javac -encoding UTF-8 -cp "%JAR%;out" -d out model\User.java model\ChildProfile.java model\Video.java model\GameScore.java model\CounsellingSession.java model\Feedback.java
if errorlevel 1 ( echo FAILED model & pause & exit )

echo [3] Compiling dao...
javac -encoding UTF-8 -cp "%JAR%;out" -d out dao\ChildDAO.java dao\UserDAO.java dao\GameScoreDAO.java dao\CounsellingDAO.java dao\FeedbackDAO.java dao\StreakDAO.java dao\AdminDAO.java
if errorlevel 1 ( echo FAILED dao & pause & exit )

echo [4] Compiling service...
javac -encoding UTF-8 -cp "%JAR%;out" -d out service\VideoService.java
if errorlevel 1 ( echo FAILED service & pause & exit )

echo [5] Compiling UI components...
javac -encoding UTF-8 -cp "%JAR%;out" -d out ui\RoundedPanel.java ui\GradientButton.java ui\StyledTextField.java
if errorlevel 1 ( echo FAILED UI components & pause & exit )

echo [6] Compiling Game Engines...
javac -encoding UTF-8 -cp "%JAR%;out" -d out ui\MathQuizGame.java ui\SpellItGame.java ui\WorldFlagsGame.java ui\AnimalQuizGame.java ui\ColorMixGame.java ui\WordBuilderGame.java
if errorlevel 1 ( echo FAILED Game Engines & pause & exit )

echo [7] Compiling Main UI Frames...
javac -encoding UTF-8 -cp "%JAR%;out" -d out ui\LoginFrame.java ui\RegisterFrame.java ui\AdminFrame.java ui\ParentFrame.java ui\DashboardFrame.java ui\WelcomeSliderPanel.java
if errorlevel 1 ( echo FAILED UI frames & pause & exit )

echo [8] Compiling Main Entry...
javac -encoding UTF-8 -cp "%JAR%;out" -d out Main.java
if errorlevel 1 ( echo FAILED Main & pause & exit )

echo.
echo  =====================================================
echo   SUCCESS! Launching S.A.N.S.K.A.R...
echo  =====================================================
echo.
java -cp "out;%JAR%" com.babylearn.Main
pause