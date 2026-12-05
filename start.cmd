@echo off
chcp 65001 >nul
setlocal EnableDelayedExpansion
rem ==========================================================================
rem  Thu Chi - bấm đúp file này để bật app và mở trình duyệt.
rem  Cách chính: chạy bằng Docker (app chạy nền, tắt bằng stop.cmd).
rem  Máy chưa cài Docker: tự dùng bản Node.js gọn nhẹ tải từ nodejs.org.
rem ==========================================================================
cd /d "%~dp0"
title Thu Chi
if not defined PORT set "PORT=5050"
set "URL=http://localhost:%PORT%"
rem Kiểm tra qua 127.0.0.1: tránh chờ lâu khi Windows thử IPv6 (::1) trước
set "CHECK=http://127.0.0.1:%PORT%/api/hoat-dong"

echo.
echo    ^(^)^_^(^)   THU CHI - quản lý thu chi cá nhân
echo    ^( o.o ^)   ------------------------------------
echo.

rem --- 1) App đang chạy sẵn thì chỉ mở trình duyệt ---
call :is_up 1
if !errorlevel! equ 0 (
  echo    App đang chạy sẵn rồi, mở trình duyệt...
  call :open_browser
  ping -n 4 127.0.0.1 >nul
  exit /b 0
)

rem --- 2) Cách chính: Docker ---
where docker >nul 2>nul
if !errorlevel! neq 0 (
  echo    Máy chưa cài Docker Desktop.
  echo    Muốn chạy bằng Docker: tải ở https://www.docker.com/products/docker-desktop/ rồi bấm lại start.cmd.
  echo    Bây giờ app sẽ chạy bằng Node.js gọn nhẹ thay thế.
  echo.
  goto :node
)

docker info >nul 2>nul
if !errorlevel! neq 0 (
  echo    Docker Desktop đang tắt, đang mở Docker Desktop...
  echo    ^(lần đầu có thể mất 1-2 phút^)
  if exist "%ProgramFiles%\Docker\Docker\Docker Desktop.exe" start "" "%ProgramFiles%\Docker\Docker\Docker Desktop.exe"
  if exist "%LOCALAPPDATA%\Programs\DockerDesktop\Docker Desktop.exe" start "" "%LOCALAPPDATA%\Programs\DockerDesktop\Docker Desktop.exe"
  for /l %%i in (1,1,90) do (
    docker info >nul 2>nul && goto :docker_ready
    ping -n 3 127.0.0.1 >nul
  )
  echo.
  echo    Docker Desktop chưa sẵn sàng sau 3 phút. Mở Docker Desktop bằng tay,
  echo    chờ nó báo "Engine running" rồi bấm lại start.cmd nhé.
  echo.
  pause
  exit /b 1
)

:docker_ready
echo    Đang bật app bằng Docker...
echo    ^(lần đầu Docker tải bản Node.js khoảng 50 MB, chờ chút nhé^)
echo.
docker compose up -d
if !errorlevel! neq 0 (
  echo.
  echo    Bật app bằng Docker bị lỗi ^(xem dòng báo lỗi phía trên^).
  echo.
  pause
  exit /b 1
)
call :is_up 60
if !errorlevel! neq 0 (
  echo    App chưa trả lời sau 60 giây. Xem log bằng lệnh: docker compose logs
  pause
  exit /b 1
)
echo.
echo    App đã chạy: %URL%
echo.
echo    *  App chạy NỀN trong Docker: đóng cửa sổ này app vẫn chạy.
echo    *  Muốn TẮT app: bấm đúp stop.cmd
echo    *  Dữ liệu nằm trong thư mục "data".
echo.
call :open_browser
ping -n 8 127.0.0.1 >nul
exit /b 0

rem ==========================================================================
rem  Dự phòng: chạy bằng Node.js (máy chưa có Docker)
rem ==========================================================================
:node
set "NODE="
rem "node -v" in ra dạng v24.1.0 -> lấy số đầu (24)
for /f "tokens=1 delims=v." %%v in ('node -v 2^>nul') do (
  if %%v GEQ 20 set "NODE=node"
)
if not defined NODE if exist ".node\node.exe" set "NODE=%CD%\.node\node.exe"
if not defined NODE (
  echo    Đang tải bản Node.js gọn nhẹ từ nodejs.org...
  echo    ^(khoảng 40 MB, chỉ tải lần đầu, không cần cài đặt^)
  echo.
  powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\get-node.ps1"
  if exist ".node\node.exe" (
    set "NODE=%CD%\.node\node.exe"
  ) else (
    echo.
    echo    Không tải được Node.js. Kiểm tra kết nối mạng rồi bấm lại start.cmd nhé.
    echo.
    pause
    exit /b 1
  )
)
echo    Đang bật app... Trình duyệt sẽ tự mở trang %URL%
echo.
echo    *  ĐỂ CỬA SỔ NÀY MỞ trong lúc dùng app.
echo    *  ĐÓNG cửa sổ này = TẮT app. Dữ liệu nằm trong thư mục "data".
echo.
if not defined NO_BROWSER start "" /b powershell -NoProfile -Command "for ($i = 0; $i -lt 60; $i++) { try { Invoke-WebRequest '%CHECK%' -UseBasicParsing -TimeoutSec 1 | Out-Null; Start-Process '%URL%'; break } catch { Start-Sleep -Milliseconds 500 } }"
"%NODE%" server.js
echo.
echo    App đã tắt.
pause
exit /b 0

rem ==========================================================================
rem  :is_up N  -> errorlevel 0 nếu app trả lời trong khoảng N lần thử (mỗi lần ~1 giây)
rem ==========================================================================
:is_up
powershell -NoProfile -Command "for ($i = 0; $i -lt %1; $i++) { try { Invoke-WebRequest '%CHECK%' -UseBasicParsing -TimeoutSec 2 | Out-Null; exit 0 } catch { Start-Sleep -Milliseconds 800 } }; exit 1"
exit /b %errorlevel%

:open_browser
if not defined NO_BROWSER start "" "%URL%"
exit /b 0
