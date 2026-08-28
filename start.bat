@echo off
setlocal
title ShareTube
cd /d "%~dp0"

set PORT=8777

echo.
echo   ShareTube - servidor local
echo   --------------------------
echo.

REM O Chrome so libera captura de tela em https:// ou http://localhost.
REM Por isso servimos o arquivo em vez de abrir com duplo clique.

where py >nul 2>&1
if %ERRORLEVEL%==0 (
  echo   Servindo em http://localhost:%PORT%  ^(Python^)
  start "" "http://localhost:%PORT%/index.html"
  py -m http.server %PORT%
  goto :eof
)

where python >nul 2>&1
if %ERRORLEVEL%==0 (
  echo   Servindo em http://localhost:%PORT%  ^(Python^)
  start "" "http://localhost:%PORT%/index.html"
  python -m http.server %PORT%
  goto :eof
)

where npx >nul 2>&1
if %ERRORLEVEL%==0 (
  echo   Servindo em http://localhost:%PORT%  ^(Node^)
  start "" "http://localhost:%PORT%/index.html"
  npx --yes serve -l %PORT% .
  goto :eof
)

echo   Nao encontrei Python nem Node instalado.
echo.
echo   Opcoes:
echo     1^) Instale o Python:  https://python.org/downloads  ^(marque "Add to PATH"^)
echo     2^) Ou publique a pasta no GitHub Pages / Netlify e use pelo link
echo.
pause
