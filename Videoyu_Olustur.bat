@echo off
setlocal
set "APP_DIR=%~dp0"
cd /d "%APP_DIR%"

if not exist "%APP_DIR%requirements.txt" (
  echo requirements.txt bulunamadi. Tum ZIP dosyasini ayni klasore ayiklayin.
  pause
  exit /b 1
)
if not exist "%APP_DIR%white_lily.py" (
  echo white_lily.py bulunamadi. Tum ZIP dosyasini ayni klasore ayiklayin.
  pause
  exit /b 1
)

where py >nul 2>nul
if errorlevel 1 (
  echo Python 3 bulunamadi. Python 3 kurup bu dosyayi yeniden calistirin.
  pause
  exit /b 1
)

echo Gerekli kutuphaneler kontrol ediliyor...
py -3 -m pip install -r "%APP_DIR%requirements.txt"
if errorlevel 1 (
  echo Kutuphaneler kurulamadi. Internet baglantisini ve Python kurulumunu kontrol edin.
  pause
  exit /b 1
)

echo Zambak animasyonu MP4 olarak olusturuluyor...
py -3 "%APP_DIR%white_lily.py" --export social
if errorlevel 1 (
  echo Video olusturulamadi.
  pause
  exit /b 1
)

echo Video video klasorune kaydedildi.
pause
