@echo off
title SIMPEL-IF - Yayasan Tarbiyatul Mukmin Pabelan
color 1F
cls
echo ====================================================================
echo             SIMPEL-IF - YAYASAN TARBIYATUL MUKMIN PABELAN MAGELANG
echo       Sistem Informasi Manajemen Pembayaran Elektronik
echo ====================================================================
echo.
echo  [1/2] Menyiapkan server web lokal di port 8080...
echo  [2/2] Membuka browser: http://localhost:8080/
echo.
echo  PENTING: Jangan tutup jendela hitam ini selama menggunakan SIMPEL-IF.
echo  Tekan Ctrl+C untuk menghentikan server web kapan saja.
echo ====================================================================
echo.

rem Buka browser secara otomatis setelah jeda singkat
start "" powershell -NoProfile -Command "Start-Sleep -Milliseconds 1200; Start-Process 'http://localhost:8080/'"

rem Jalankan Web Server menggunakan PowerShell bawaan Windows (tanpa perlu Node.js atau Apache)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1" -Port 8080

pause
