# ======================================================================
# build.ps1 —— 编译《移动机器人避障实验》报告（XeLaTeX 连跑两遍）
# 说明：longtable 第一遍测分页点、第二遍定稿；交叉引用同理需要两轮。
# 用法：powershell -ExecutionPolicy Bypass -File build.ps1
#       （或在本目录直接执行 .\build.ps1；需已安装 MiKTeX / TeX Live 的 XeLaTeX）
# ======================================================================
Set-Location -LiteralPath $PSScriptRoot

Write-Host "[1/2] xelatex 第一遍 ..." -ForegroundColor Cyan
xelatex -interaction=nonstopmode main.tex
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: 第一遍编译失败（exit=$LASTEXITCODE），详见 main.log" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "[2/2] xelatex 第二遍 ..." -ForegroundColor Cyan
xelatex -interaction=nonstopmode main.tex
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: 第二遍编译失败（exit=$LASTEXITCODE），详见 main.log" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "OK: main.pdf 编译完成（XeLaTeX 两遍）。" -ForegroundColor Green
