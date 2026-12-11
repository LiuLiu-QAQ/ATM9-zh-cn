param(
    [Parameter(Mandatory = $true)]
    [string]$InstancePath
)

$ErrorActionPreference = "Stop"
$source = Split-Path -Parent $MyInvocation.MyCommand.Path
$instance = (Resolve-Path -LiteralPath $InstancePath).Path

if (-not (Test-Path -LiteralPath (Join-Path $instance "mods"))) {
    throw "目标目录不像 Minecraft 实例：$instance"
}

$backup = Join-Path $instance ("options.txt.bak-" + (Get-Date -Format "yyyyMMdd-HHmmss"))
if (Test-Path -LiteralPath (Join-Path $instance "options.txt")) {
    Copy-Item -LiteralPath (Join-Path $instance "options.txt") -Destination $backup
}

foreach ($folder in @("config", "kubejs", "mods", "resourcepacks")) {
    $from = Join-Path $source $folder
    if (-not (Test-Path -LiteralPath $from)) { continue }
    $to = Join-Path $instance $folder
    New-Item -ItemType Directory -Force -Path $to | Out-Null
    Copy-Item -Path (Join-Path $from "*") -Destination $to -Recurse -Force
}

$optionsPath = Join-Path $instance "options.txt"
if (Test-Path -LiteralPath $optionsPath) {
    $lines = Get-Content -LiteralPath $optionsPath -Encoding UTF8
    $packEntry = 'file/ATM9-1.1.1-完整汉化-1.20.1.zip'
    $updated = @()
    $foundPacks = $false
    $foundLang = $false
    foreach ($line in $lines) {
        if ($line -like "resourcePacks:*") {
            $foundPacks = $true
            $json = $line.Substring($line.IndexOf(":") + 1)
            try { $packs = @($json | ConvertFrom-Json) } catch { $packs = @() }
            $packs = @($packs | Where-Object { $_ -ne $packEntry })
            # Minecraft options.txt 中 resourcePacks 越靠后优先级越高（游戏内显示在最上方）
            $packs = @($packs) + @($packEntry)
            $updated += "resourcePacks:" + (ConvertTo-Json -InputObject @($packs) -Compress)
        } elseif ($line -like "lang:*") {
            $foundLang = $true
            $updated += "lang:zh_cn"
        } else {
            $updated += $line
        }
    }
    if (-not $foundPacks) {
        $defaultPacks = @("vanilla", "mod_resources", $packEntry)
        $updated += "resourcePacks:" + (ConvertTo-Json -InputObject $defaultPacks -Compress)
    }
    if (-not $foundLang) {
        $updated += "lang:zh_cn"
    }
    [System.IO.File]::WriteAllLines($optionsPath, $updated, [System.Text.UTF8Encoding]::new($false))
}

Write-Host "汉化已安装到：$instance"
Write-Host "已自动配置简体中文并置顶汉化资源包（原 options.txt 已备份）。如未生效请在游戏内手动检查。"
