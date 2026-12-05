# Đồng bộ bộ Skill sang nhiều công cụ AI mà không ghi đè cấu hình có sẵn
$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillsDir = Join-Path $RepoRoot "skills"

Write-Host "=== Đồng bộ AI Workflow Skills ===" -ForegroundColor Cyan

# 1. Xuất bản sang Claude Code / Gemini CLI (~/.claude/skills)
$ClaudeSkillsTarget = Join-Path $env:USERPROFILE ".claude\skills"
if (-not (Test-Path $ClaudeSkillsTarget)) {
    New-Item -ItemType Directory -Path $ClaudeSkillsTarget -Force | Out-Null
}
Get-ChildItem -Path $SkillsDir -Directory | ForEach-Object {
    $Dest = Join-Path $ClaudeSkillsTarget $_.Name
    Copy-Item -Path $_.FullName -Destination $Dest -Recurse -Force
    Write-Host "[Claude/CLI] Đã đồng bộ: $($_.Name)" -ForegroundColor Green
}

# 2. Tạo tệp gộp duy nhất (bundle) để import nhanh vào Gemini Web hoặc các chat AI khác
$BundlePath = Join-Path $RepoRoot "ALL_SKILLS_BUNDLE.md"
$BundleContent = @("# Bộ Quy Chuẩn AI Workflow Skills (Gộp tự động)`n")
Get-ChildItem -Path $SkillsDir -Directory | ForEach-Object {
    $SkillFile = Join-Path $_.FullName "SKILL.md"
    if (Test-Path $SkillFile) {
        $BundleContent += "`n---`n"
        $BundleContent += (Get-Content -Path $SkillFile -Raw -Encoding UTF8)
    }
}
Set-Content -Path $BundlePath -Value ($BundleContent -join "`n") -Encoding UTF8
Write-Host "[Bundle] Đã tạo tệp gộp: $BundlePath" -ForegroundColor Yellow

# 3. Xuất quy tắc tương thích Cursor / Cline vào thư mục dự án nếu truyền tham số -ProjectPath
param([string]$ProjectPath = "")
if ($ProjectPath -and (Test-Path $ProjectPath)) {
    $CursorRulesDir = Join-Path $ProjectPath ".cursor\rules"
    New-Item -ItemType Directory -Path $CursorRulesDir -Force | Out-Null
    Get-ChildItem -Path $SkillsDir -Directory | ForEach-Object {
        $Src = Join-Path $_.FullName "SKILL.md"
        $Dst = Join-Path $CursorRulesDir "$($_.Name).mdc"
        Copy-Item -Path $Src -Destination $Dst -Force
    }
    Write-Host "[Cursor/IDE] Đã đồng bộ rules vào: $CursorRulesDir" -ForegroundColor Green
}
