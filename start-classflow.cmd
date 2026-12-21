@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ClassFlow 本机测试服务
 echo 浏览器打开：http://localhost:8000/workbench.html
 echo 请保留此窗口，结束测试时按 Ctrl+C。
py -3 --version >nul 2>nul
if not errorlevel 1 (
  py -3 -m http.server 8000 --bind 127.0.0.1 --directory "05-实施成果\site"
  goto finished
)
python -c "import sys; sys.exit(sys.version_info.major != 3)" >nul 2>nul
if not errorlevel 1 (
  python -m http.server 8000 --bind 127.0.0.1 --directory "05-实施成果\site"
  goto finished
)
echo 未找到 Python 3。请把此提示告诉技术支持，先不要继续登录。
:finished
pause
