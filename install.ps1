<#
.SYNOPSIS
    DeepSeek Harness (DSH) 公开模板一键安装脚本（仅从官方源下载，不含任何模型密钥或账号）
.DESCRIPTION
    1. 检查 Node.js / npm / pnpm / Git 环境（缺失则提示官方下载地址并退出）
    2. 从官方 npm registry 安装 @deepseek-ai/dsh
    3. 初始化或备份并导入脱敏配置（保留主题、界面、搜索、权限门，模型接入留空）
    4. 按 plugins.json 逐个从官方源安装插件（支持 -IncludeOptional 加装可选插件）
    5. 输出中文指引，提示用户填写自己的模型凭证并启动 DSH
.NOTES
    兼容 Windows PowerShell 5.1 及 PowerShell 7+
    可先下载审查本脚本后再执行：powershell -ExecutionPolicy Bypass -File .\install.ps1
#>
[CmdletBinding()]
param(
    [string]$Profile = "desktop",
    [string]$DshVersion = "0.4.0-rc.1",
    [string]$RepoOwner = "alexkaokao",
    [string]$RepoName = "alexs-dsh",
    [string]$Branch = "main",
    [switch]$IncludeOptional,
    [switch]$SkipDshInstall
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# 官方源常量（禁止任何非官方下载地址）
$OfficialNpmRegistry = "https://registry.npmjs.org"
$OfficialDshRepo     = "https://github.com/deepseek-ai/deepseek-harness"
$OfficialTemplateRaw = "https://raw.githubusercontent.com/$RepoOwner/$RepoName/$Branch"

function Write-Step {
    param([int]$Index, [int]$Total, [string]$Message)
    Write-Host ""
    Write-Host "[$Index/$Total] $Message" -ForegroundColor Cyan
}

function Fail-AndStop {
    param([string]$Message)
    Write-Host ""
    Write-Host "【失败已停止】$Message" -ForegroundColor Red
    exit 1
}

function Ensure-Command {
    param([string]$Name, [string]$OfficialUrl, [string]$Tip)
    if (-not (Get-Command $Name -ErrorAction SilentlyContinue)) {
        Fail-AndStop "未检测到 $Name。请先从官方地址安装：$OfficialUrl （$Tip）"
    }
}

function Get-TemplateTextFile {
    param([string]$RelPath, [string]$LocalRoot)
    if ($LocalRoot) {
        $localPath = Join-Path $LocalRoot ($RelPath -replace '/', '\')
        if (Test-Path -LiteralPath $localPath) {
            return (Get-Content -LiteralPath $localPath -Raw -Encoding UTF8)
        }
        Fail-AndStop "本地模板缺少文件：$localPath"
    }
    $url = "$OfficialTemplateRaw/$RelPath"
    try {
        $resp = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 30
        return [string]$resp.Content
    } catch {
        Fail-AndStop "从 GitHub 模板仓库下载失败：$url`n原因：$($_.Exception.Message)"
    }
}

$TotalSteps = 6
Write-Host "==========================================================" -ForegroundColor Green
Write-Host "  Alex 的 DSH（DeepSeek Harness 公开模板安装向导）" -ForegroundColor Green
Write-Host "  目标 Profile: $Profile | 官方源: $OfficialNpmRegistry" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Green

# 确定本地模板根目录（若通过 irm | iex 远程运行则为空，改为从 GitHub 官方 raw 拉取）
$LocalTemplateRoot = $null
if ($PSScriptRoot -and (Test-Path -LiteralPath (Join-Path $PSScriptRoot "plugins.json"))) {
    $LocalTemplateRoot = $PSScriptRoot
    Write-Host "运行模式：本地模板目录 ($LocalTemplateRoot)" -ForegroundColor DarkGray
} else {
    Write-Host "运行模式：远程拉取模板 ($OfficialTemplateRaw)" -ForegroundColor DarkGray
}

# ── 第 1 步：检查运行环境 ─────────────────────────────────────────────────────
Write-Step 1 $TotalSteps "检查 Node.js、npm、pnpm、Git 基础环境..."
Ensure-Command -Name "node" -OfficialUrl "https://nodejs.org" -Tip "建议安装 LTS 版本"
Ensure-Command -Name "npm"  -OfficialUrl "https://nodejs.org" -Tip "随 Node.js 官方包附带"
Ensure-Command -Name "pnpm" -OfficialUrl "https://pnpm.io"    -Tip "或安装 Node 后运行 npm install -g pnpm"
Ensure-Command -Name "git"  -OfficialUrl "https://git-scm.com" -Tip "用于安装 GitHub 来源的官方插件"

$nodeVer = (& node -v 2>&1) -join ""
$pnpmVer = (& pnpm -v 2>&1) -join ""
Write-Host "  已就绪：node $nodeVer | pnpm $pnpmVer" -ForegroundColor Green

# ── 第 2 步：加载插件清单 ─────────────────────────────────────────────────────
Write-Step 2 $TotalSteps "读取模板插件清单 plugins.json..."
$manifestText = Get-TemplateTextFile -RelPath "plugins.json" -LocalRoot $LocalTemplateRoot
try {
    $manifest = $manifestText | ConvertFrom-Json
} catch {
    Fail-AndStop "plugins.json 解析失败：$($_.Exception.Message)"
}
$pluginList = @($manifest.plugins)
if ($IncludeOptional -and $manifest.optionalPlugins) {
    $pluginList += @($manifest.optionalPlugins)
}
Write-Host "  待安装插件数量：$($pluginList.Count) 个（全部来自官方 npm 或官方 GitHub）" -ForegroundColor Green

# ── 第 3 步：安装官方 @deepseek-ai/dsh ────────────────────────────────────────
Write-Step 3 $TotalSteps "从官方 npm 源安装 @deepseek-ai/dsh@$DshVersion..."
if ($SkipDshInstall) {
    Ensure-Command -Name "dsh" -OfficialUrl $OfficialDshRepo -Tip "你传入了 -SkipDshInstall，但当前找不到 dsh 命令"
    Write-Host "  已跳过安装（使用当前 dsh）" -ForegroundColor Yellow
} else {
    & npm install -g "@deepseek-ai/dsh@$DshVersion" "--registry=$OfficialNpmRegistry"
    if ($LASTEXITCODE -ne 0) {
        Fail-AndStop "安装 @deepseek-ai/dsh@$DshVersion 失败（退出码 $LASTEXITCODE）。请检查网络或 npm 权限后重试。"
    }
    $dshVer = (& dsh --version 2>&1) -join ""
    Write-Host "  DSH CLI 安装完成，版本：$dshVer" -ForegroundColor Green
}

# ── 第 4 步：准备目录并导入脱敏配置（自动备份旧文件）─────────────────────────
Write-Step 4 $TotalSteps "准备 DSH 配置目录并导入脱敏配置..."
$DshHome = if ($env:DSH_HOME) { $env:DSH_HOME } else { Join-Path $env:USERPROFILE ".dsh" }
$ProfileDir = Join-Path $DshHome (Join-Path "profiles" $Profile)
$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

New-Item -ItemType Directory -Path $ProfileDir -Force | Out-Null

function Write-SafeConfigFile {
    param([string]$RelSource, [string]$DestPath)
    $parent = Split-Path -Path $DestPath -Parent
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    if (Test-Path -LiteralPath $DestPath) {
        $bakPath = "$DestPath.bak-$Timestamp"
        Copy-Item -LiteralPath $DestPath -Destination $bakPath -Force
        Write-Host "  已备份旧配置：$bakPath" -ForegroundColor Yellow
    }
    $content = Get-TemplateTextFile -RelPath $RelSource -LocalRoot $LocalTemplateRoot
    [System.IO.File]::WriteAllText($DestPath, $content, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "  已写入：$DestPath" -ForegroundColor Gray
}

# 初始化 profile package.json（仅在不存在时创建，避免破坏原有字段）
$pkgJsonPath = Join-Path $ProfileDir "package.json"
$builtinBundles = @($manifest.builtinBundles)
if (Test-Path -LiteralPath $pkgJsonPath) {
    $bakPkg = "$pkgJsonPath.bak-$Timestamp"
    Copy-Item -LiteralPath $pkgJsonPath -Destination $bakPkg -Force
    Write-Host "  已备份旧 package.json：$bakPkg" -ForegroundColor Yellow
    $pkgObj = Get-Content -LiteralPath $pkgJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
} else {
    $pkgObj = [PSCustomObject]@{
        name         = "dsh-profile-$Profile"
        private      = $true
        dependencies = [PSCustomObject]@{}
        dsh          = [PSCustomObject]@{
            profile = [PSCustomObject]@{
                bundles = $builtinBundles
            }
        }
    }
    $pkgInit = $pkgObj | ConvertTo-Json -Depth 10
    [System.IO.File]::WriteAllText($pkgJsonPath, $pkgInit, (New-Object System.Text.UTF8Encoding($false)))
    Write-Host "  已初始化：$pkgJsonPath" -ForegroundColor Gray
}

# 写入 profile 配置
foreach ($f in @("cordis.yml", "cordis.patch.yml", "compatibility.json", ".npmrc", "pnpm-workspace.yaml", "dsh-zhuoer-theme/boot-colors.json")) {
    Write-SafeConfigFile -RelSource "config/profiles/desktop/$f" -DestPath (Join-Path $ProfileDir ($f -replace '/', '\'))
}

# 写入全局界面偏好（不含任何账号、路径或会话数据）
$globalFiles = @(
    "dream-skin.json",
    "pet.json",
    "pet-settings.json",
    "wallpaper/settings.json",
    "dsh-pet/main-config.jsonc",
    "dsh-windows-mcp.settings.json"
)
foreach ($gf in $globalFiles) {
    Write-SafeConfigFile -RelSource "config/globals/$gf" -DestPath (Join-Path $DshHome ($gf -replace '/', '\'))
}

# ── 第 5 步：按清单逐个从官方源安装插件 ───────────────────────────────────────
Write-Step 5 $TotalSteps "开始按清单逐个安装插件（失败将立即停止并报错）..."
$desiredBundles = New-Object System.Collections.Generic.List[string]
foreach ($b in $builtinBundles) {
    if (-not $desiredBundles.Contains([string]$b)) { $desiredBundles.Add([string]$b) }
}

Push-Location $ProfileDir
try {
    $idx = 0
    foreach ($p in $pluginList) {
        $idx++
        $pName = [string]$p.name
        $pSpec = [string]$p.installSpec
        $pSrc  = [string]$p.sourceType
        Write-Host ("  ({0}/{1}) 安装 {2} [{3}] ..." -f $idx, $pluginList.Count, $pName, $pSpec) -ForegroundColor White

        # 仅允许 npm 官方包或 github: 官方仓库
        if ($pSrc -eq "github") {
            if ($pSpec -notmatch '^github:[A-Za-z0-9_.\-]+/[A-Za-z0-9_.\-]+(#[A-Za-z0-9_.\-]+)?$') {
                Fail-AndStop "插件来源校验失败（非标准 github: 格式）：$pSpec"
            }
            & pnpm add $pSpec "--registry=$OfficialNpmRegistry"
        } elseif ($pSrc -eq "npm") {
            if ($pSpec -match '^(http:|https:|file:|link:)') {
                Fail-AndStop "插件来源校验失败（不允许直接 URL 或本地路径）：$pSpec"
            }
            & pnpm add $pSpec "--registry=$OfficialNpmRegistry"
        } else {
            Fail-AndStop "未知的插件来源类型：$pSrc ($pName)"
        }

        if ($LASTEXITCODE -ne 0) {
            Fail-AndStop "安装插件 $pName ($pSpec) 失败（退出码 $LASTEXITCODE）。请检查网络或查看上方输出，已按安全策略立即停止。"
        }

        if ($p.enableBundle -eq $true -and -not $desiredBundles.Contains($pName)) {
            $desiredBundles.Add($pName)
        }
    }
} finally {
    Pop-Location
}

# 更新 package.json 中的 dsh.profile.bundles（保留原有依赖映射）
$finalPkg = Get-Content -LiteralPath $pkgJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
if (-not $finalPkg.PSObject.Properties["dsh"]) {
    $finalPkg | Add-Member -NotePropertyName "dsh" -NotePropertyValue ([PSCustomObject]@{})
}
if (-not $finalPkg.dsh.PSObject.Properties["profile"]) {
    $finalPkg.dsh | Add-Member -NotePropertyName "profile" -NotePropertyValue ([PSCustomObject]@{})
}
$finalPkg.dsh.profile.bundles = $desiredBundles.ToArray()
$finalPkgJson = $finalPkg | ConvertTo-Json -Depth 12
[System.IO.File]::WriteAllText($pkgJsonPath, $finalPkgJson, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "  已更新 bundles 列表，共 $($desiredBundles.Count) 项。" -ForegroundColor Green

# ── 第 6 步：提示用户填写自己的模型凭证并启动 ────────────────────────────────
Write-Step 6 $TotalSteps "安装完成！最后一步：请填入你自己的模型接入信息"
Write-Host ""
Write-Host "重要说明：本模板不包含任何作者的模型接入、账号、会话或密钥。" -ForegroundColor Yellow
Write-Host ""
Write-Host "请按以下任一方式配置你自己的模型：" -ForegroundColor White
Write-Host "  方式 A（推荐）：启动后打开 DSH 界面 ->「设置」->「模型」，填写你自己的服务商与凭证。" -ForegroundColor White
Write-Host "  方式 B（配置）：编辑以下文件，参照其中的中文注释填写 agent-default-model 和 llm-pi-ai：" -ForegroundColor White
Write-Host "    $ProfileDir\cordis.patch.yml" -ForegroundColor Cyan
Write-Host "    提示：只在配置里写环境变量名，真实凭证请在系统环境变量中设置，切勿写死在配置文件里！" -ForegroundColor DarkYellow
Write-Host ""
Write-Host "启动命令：" -ForegroundColor White
Write-Host "  dsh web          （启动 Web 界面）" -ForegroundColor Green
Write-Host "  桌面版请从官方 GitHub Releases 自行下载安装：$OfficialDshRepo/releases" -ForegroundColor Gray
Write-Host ""
Write-Host "注：若安装并启用了 dsh-windows-mcp，首次启动后插件会自动将本机工具链路径写入配置。" -ForegroundColor DarkGray
