@echo off
chcp 65001 >nul
rem ==========================================================================
rem  Thu Chi - bấm đúp file này để TẮT app (bản chạy bằng Docker).
rem  Dữ liệu trong thư mục "data" vẫn giữ nguyên.
rem ==========================================================================
cd /d "%~dp0"
title Thu Chi - tắt app
echo.
echo    Đang tắt app Thu Chi...
echo.
where docker >nul 2>nul && docker compose down
rem Bản chạy bằng Node.js gọn nhẹ (máy không có Docker): tắt node.exe trong thư mục .node của app
powershell -NoProfile -Command "$d = (Resolve-Path '.').Path + '\.node\'; Get-CimInstance Win32_Process | Where-Object { $_.Name -eq 'node.exe' -and $_.ExecutablePath -and $_.ExecutablePath.StartsWith($d, 'OrdinalIgnoreCase') } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"
echo.
echo    Đã tắt app. Dữ liệu vẫn nằm trong thư mục "data".
echo    Muốn bật lại: bấm đúp start.cmd
echo.
ping -n 5 127.0.0.1 >nul
