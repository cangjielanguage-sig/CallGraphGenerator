# 仓颉函数调用图生成器 - 项目分析脚本
# 使用方法: .\analyze-project.ps1 -ProjectPath "D:\MyProject" -OutputPath "D:\Analysis"

param(
    [Parameter(Mandatory=$false)]
    [string]$ProjectPath = ".",
    
    [Parameter(Mandatory=$false)]
    [string]$OutputPath = "./analysis-output",
    
    [Parameter(Mandatory=$false)]
    [string]$ProjectName = "CangjieProject",
    
    [Parameter(Mandatory=$false)]
    [switch]$Help
)

function Show-Usage {
    Write-Host "仓颉函数调用图生成器 - 项目分析脚本" -ForegroundColor Green
    Write-Host ""
    Write-Host "用法:" -ForegroundColor Yellow
    Write-Host "  .\analyze-project.ps1 [选项]"
    Write-Host ""
    Write-Host "选项:" -ForegroundColor Yellow
    Write-Host "  -ProjectPath <路径>   指定要分析的仓颉项目路径 (默认: 当前目录)"
    Write-Host "  -OutputPath <路径>    指定输出目录 (默认: ./analysis-output)"
    Write-Host "  -ProjectName <名称>   指定项目名称 (默认: CangjieProject)"
    Write-Host "  -Help                 显示此帮助信息"
    Write-Host ""
    Write-Host "示例:" -ForegroundColor Yellow
    Write-Host "  # 分析当前目录的仓颉项目"
    Write-Host "  .\analyze-project.ps1"
    Write-Host ""
    Write-Host "  # 分析指定路径的项目"
    Write-Host "  .\analyze-project.ps1 -ProjectPath 'D:\MyCangjieProject'"
    Write-Host ""
    Write-Host "  # 完整配置分析"
    Write-Host "  .\analyze-project.ps1 -ProjectPath 'D:\MyProject' -OutputPath 'D:\Reports' -ProjectName 'MyApp'"
}

if ($Help) {
    Show-Usage
    exit 0
}

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🚀 仓颉项目分析器启动" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan

# 检查项目路径
$fullProjectPath = Resolve-Path -Path $ProjectPath -ErrorAction SilentlyContinue
if (-not $fullProjectPath) {
    Write-Host "❌ 错误: 项目路径不存在: $ProjectPath" -ForegroundColor Red
    exit 1
}

Write-Host "📁 项目路径: $fullProjectPath" -ForegroundColor White
Write-Host "📊 输出路径: $OutputPath" -ForegroundColor White
Write-Host "🏷️  项目名称: $ProjectName" -ForegroundColor White

# 检查是否存在仓颉文件
$cangjieFiles = Get-ChildItem -Path $fullProjectPath -Filter "*.cj" -Recurse
if ($cangjieFiles.Count -eq 0) {
    Write-Host "⚠️  警告: 在指定路径中未找到仓颉(.cj)文件" -ForegroundColor Yellow
    Write-Host "请确保路径包含仓颉源代码文件" -ForegroundColor Yellow
} else {
    Write-Host "✅ 发现 $($cangjieFiles.Count) 个仓颉文件" -ForegroundColor Green
    foreach ($file in $cangjieFiles | Select-Object -First 5) {
        Write-Host "   • $($file.FullName)" -ForegroundColor Gray
    }
    if ($cangjieFiles.Count -gt 5) {
        Write-Host "   ... 还有 $($cangjieFiles.Count - 5) 个文件" -ForegroundColor Gray
    }
}

Write-Host ""
Write-Host "🔧 准备分析..." -ForegroundColor Yellow

# 创建输出目录
if (-not (Test-Path $OutputPath)) {
    New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
    Write-Host "✅ 创建输出目录: $OutputPath" -ForegroundColor Green
}

# 检查分析器是否存在
$analyzerPath = Join-Path (Split-Path $PSScriptRoot -Parent) "D:\cangjie-build\main.exe"
if (-not (Test-Path $analyzerPath)) {
    Write-Host "❌ 错误: 找不到分析器可执行文件" -ForegroundColor Red
    Write-Host "请确保已编译仓颉分析器: $analyzerPath" -ForegroundColor Red
    exit 1
}

Write-Host "🚀 开始分析项目..." -ForegroundColor Green
Write-Host ""

# 运行分析器
try {
    Set-Location -Path $fullProjectPath
    & $analyzerPath
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Cyan
        Write-Host "🎉 分析完成!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Cyan
        
        # 显示生成的文件
        $buildDir = Join-Path $fullProjectPath "build"
        if (Test-Path $buildDir) {
            Write-Host "📋 生成的文件:" -ForegroundColor White
            Get-ChildItem -Path $buildDir | ForEach-Object {
                Write-Host "   • $($_.Name)" -ForegroundColor Gray
            }
            
            Write-Host ""
            Write-Host "💡 使用建议:" -ForegroundColor Yellow
            Write-Host "   • 查看 build/analysis-report.md 获取详细报告"
            Write-Host "   • 使用 Graphviz 渲染 build/call-graph.dot"
            Write-Host "   • 在 GitHub 中查看 build/call-graph.mermaid.md"
        }
    } else {
        Write-Host "❌ 分析失败，退出码: $LASTEXITCODE" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ 运行分析器时出错: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "分析完成。" -ForegroundColor Green