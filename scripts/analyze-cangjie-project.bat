@echo off
chcp 65001 > nul
setlocal EnableDelayedExpansion

echo ========================================
echo 🚀 仓颉函数调用图生成器 v1.1
echo ========================================
echo.

if "%1"=="--help" (
    echo 用法: analyze-cangjie-project.bat [项目路径]
    echo.
    echo 参数:
    echo   项目路径    要分析的仓颉项目目录路径 ^(可选^)
    echo   --help     显示此帮助信息
    echo.
    echo 示例:
    echo   # 分析当前目录
    echo   analyze-cangjie-project.bat
    echo.
    echo   # 分析指定目录
    echo   analyze-cangjie-project.bat "D:\MyCangjieProject"
    echo.
    echo   # 分析相对路径项目
    echo   analyze-cangjie-project.bat "..\MyProject"
    echo.
    goto :end
)

set "PROJECT_PATH=%~1"
if "%PROJECT_PATH%"=="" set "PROJECT_PATH=%cd%"

echo 📁 分析目标: %PROJECT_PATH%

:: 检查目录是否存在
if not exist "%PROJECT_PATH%" (
    echo ❌ 错误: 指定的项目路径不存在
    echo 路径: %PROJECT_PATH%
    goto :error
)

:: 检查是否包含仓颉文件
set "CANGJIE_COUNT=0"
for /r "%PROJECT_PATH%" %%f in (*.cj) do (
    set /a CANGJIE_COUNT+=1
)

if %CANGJIE_COUNT%==0 (
    echo ⚠️ 警告: 在指定路径中未找到仓颉^(.cj^)文件
    echo 请确保路径包含仓颉源代码文件
    echo.
) else (
    echo ✅ 发现 %CANGJIE_COUNT% 个仓颉文件
    echo.
)

:: 检查分析器是否存在
set "ANALYZER=D:\cangjie-build\main.exe"
if not exist "%ANALYZER%" (
    echo ❌ 错误: 找不到分析器可执行文件
    echo 路径: %ANALYZER%
    echo 请确保已编译仓颉分析器
    goto :error
)

echo 🔧 准备分析...
echo.

:: 切换到项目目录并运行分析
cd /d "%PROJECT_PATH%"
echo 🚀 开始分析项目...
echo.

"%ANALYZER%"

if %ERRORLEVEL%==0 (
    echo.
    echo ========================================
    echo 🎉 分析完成!
    echo ========================================
    echo.
    
    :: 显示生成的文件
    if exist "build" (
        echo 📋 生成的文件:
        for %%f in (build\*) do echo    • %%~nxf
        echo.
        
        echo 💡 使用建议:
        echo    • 查看 build\analysis-report.md 获取详细报告
        echo    • 使用 Graphviz 渲染 build\call-graph.dot
        echo    • 在 GitHub 中查看 build\call-graph.mermaid.md
        echo.
        
        :: 尝试打开报告文件
        if exist "build\analysis-report.md" (
            echo 📖 正在打开分析报告...
            start "" "build\analysis-report.md"
        )
    )
    
    echo ✅ 分析成功完成
) else (
    echo ❌ 分析失败，退出码: %ERRORLEVEL%
    goto :error
)

goto :end

:error
echo.
echo 💡 故障排除:
echo    1. 确保项目包含 .cj 文件
echo    2. 检查分析器是否已正确编译
echo    3. 确保有足够的磁盘空间
echo    4. 检查路径是否包含特殊字符
echo.
exit /b 1

:end
echo.
echo 分析完成。按任意键退出...
pause > nul