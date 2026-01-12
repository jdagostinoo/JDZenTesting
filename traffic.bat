@echo off
echo ===== Generating traffic for Aikido ZEN demo =====

REM --- VALID TRAFFIC (20) ---
echo Sending valid requests...
for /L %%i in (1,1,20) do (
  curl -s "http://localhost:3000/user?name=admin" > nul
)

REM --- SQL INJECTION (15) ---
echo Sending SQL injection attempts...
for /L %%i in (1,1,15) do (
  curl -s "http://localhost:3000/user?name=' OR '1'='1" > nul
)

REM --- COMMAND INJECTION (15) ---
echo Sending command injection attempts...
for /L %%i in (1,1,15) do (
  curl -s "http://localhost:3000/ping?host=8.8.8.8;dir" > nul
)

REM --- PATH TRAVERSAL (10) ---
echo Sending path traversal attempts...
for /L %%i in (1,1,10) do (
  curl -s "http://localhost:3000/user?name=../../../../windows/system32/drivers/etc/hosts" > nul
)

echo ===== Traffic generation completed =====
pause
