@echo off
setlocal

echo [1/4] Web dosyalari ana dizinden guncelleniyor...
set "WWW_DIR=www"
set "ROOT_DIR=.."

REM Ana dizindeki (appdevelopment disindaki) tum dosyalari www klasorune senkronize eder.
robocopy "%ROOT_DIR%" "%WWW_DIR%" /E /XD "appdevelopment" ".git" ".vscode" ".gemini" "tmp" "__pycache__" /XF "main.py" "README.md" "android_build_plani.md" "logo_prompt.md" /NFL /NDL /NJH /NJS /nc /ns /np

REM Yonlendirme amaciyla www/index.html dosyasini olusturuyoruz
echo ^<!DOCTYPE html^> > "%WWW_DIR%\index.html"
echo ^<html^> >> "%WWW_DIR%\index.html"
echo ^<head^> >> "%WWW_DIR%\index.html"
echo     ^<meta http-equiv="refresh" content="0; url=ekogokhan/index.html"^> >> "%WWW_DIR%\index.html"
echo     ^<title^>EkoGokhan^</title^> >> "%WWW_DIR%\index.html"
echo ^</head^> >> "%WWW_DIR%\index.html"
echo ^<body^> >> "%WWW_DIR%\index.html"
echo     ^<script^> >> "%WWW_DIR%\index.html"
echo         window.location.href = "ekogokhan/index.html"; >> "%WWW_DIR%\index.html"
echo     ^</script^> >> "%WWW_DIR%\index.html"
echo ^</body^> >> "%WWW_DIR%\index.html"
echo ^</html^> >> "%WWW_DIR%\index.html"

echo [2/4] Capacitor web dosyalari Android projesine aktariliyor...
call npx cap sync android

echo [3/4] Android APK derleniyor...
cd android
set JAVA_HOME=C:\Program Files\Android\Android Studio\jbr
call gradlew.bat clean
call gradlew.bat assembleDebug
cd ..

echo [4/4] APK arsive kopyalaniyor...
set "ARCHIVE_DIR=apk_arsiv"
if not exist "%ARCHIVE_DIR%" mkdir "%ARCHIVE_DIR%"

for /f "delims=" %%a in ('powershell -Command "Get-Date -format 'yyyyMMdd_HHmmss'"') do set TIMESTAMP=%%a
for /f "delims=" %%a in ('powershell -Command "$a=@('Cyber','Neon','Cosmic','Mighty','Brave','Silent','Phantom','Epic','Savage','Wild','Iron','Shadow','Frost','Crimson','Golden','Dark','Light','Toxic','Quantum','Mystic','Noble','Fierce','Rapid','Stellar','Lunar','Solar','Galactic','Hidden','Cool','Super','Hyper','Ultra','Mega','Giga','Tera','Secret','Lost','Fallen','Risen','Ancient','Modern','Future','Retro','Classic','Elite','Prime','Alpha','Omega','Delta','Gamma','Beta','Silver','Bronze','Crystal','Diamond','Ruby','Jade','Void','Abyssal','Astral','Divine','Unholy','Sacred','Cursed','Blessed','Mad','Crazy','Insane','Sane','Happy','Sad','Angry','Calm','Peaceful','Violent','Cruel','Kind','Gentle','Rough','Hard','Soft','Quick','Slow','Fast','Swift'); $n=@('Ninja','Dragon','Falcon','Wolf','Tiger','Knight','Ranger','Ghost','Hunter','Viper','Phoenix','Samurai','Bear','Eagle','Shark','Lion','Fox','Panda','Robot','Cyborg','Mutant','Alien','Zombie','Vampire','Werewolf','Wizard','Mage','Warlock','Sorcerer','King','Queen','Prince','Princess','Duke','Lord','Baron','Champion','Hero','Villain','Rogue','Thief','Assassin','Sniper','Soldier','Warrior','Fighter','Brawler','Gladiator','Spartan','Titan','God','Goddess','Demon','Devil','Angel','Spirit','Soul','Phantom','Specter','Wraith','Banshee','Goblin','Orc','Troll','Ogre','Giant','Dwarf','Elf','Fairy','Pixie','Sprite','Golem','Gargoyle','Gryphon','Unicorn','Pegasus','Centaur','Minotaur','Hydra','Kraken','Leviathan','Behemoth'); Write-Output ($a[(Get-Random -Max $a.Length)] + $n[(Get-Random -Max $n.Length)])"') do set RANDOM_NAME=%%a
set "NEW_APK_NAME=ekogokhan_%RANDOM_NAME%_%TIMESTAMP%.apk"
set "DEST_PATH=%ARCHIVE_DIR%\%NEW_APK_NAME%"

copy /y "android\app\build\outputs\apk\debug\app-debug.apk" "%DEST_PATH%" >nul

echo.
echo ==========================================================
echo BASARILI! Yeni APK su konuma kaydedildi:
echo %cd%\%DEST_PATH%
echo ==========================================================
echo.
pause
