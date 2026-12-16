param([string]$TestRoot)
$ErrorActionPreference='Stop'
$ProgressPreference='SilentlyContinue'
$homeDir=if($TestRoot){$TestRoot}elseif($env:CODEX_HOME){$env:CODEX_HOME}else{"$HOME\.codex"}
$zip="$PSScriptRoot\skills.zip"
if((Get-FileHash $zip).Hash -ne 'DE1AC2191D14FBFE014A83A97A04CEBF84BB4CFBAC8337E00B0D3F8E377E5515'){throw '技能包校验失败'}
$root=Join-Path $homeDir skills
New-Item -ItemType Directory -Force -Path $root | Out-Null
$stage=Join-Path $homeDir ('stage-'+[guid]::NewGuid())
New-Item -ItemType Directory -Path $stage | Out-Null
tar.exe -xf $zip -C $stage
if($LASTEXITCODE -or @(Get-ChildItem "$stage\*\SKILL.md").Count -ne 29){throw '解压失败，请检查系统 tar.exe'}
$n=0
foreach($d in Get-ChildItem $stage -Directory){
 $dest=Join-Path $root $d.Name
 if($d.Name -eq 'dual-ai-research'){
  $prev=Join-Path $dest 'scripts/review.py'
  if((Test-Path $prev) -and (Get-FileHash $prev).Hash -eq '97CBE145CE26477C7D97E1388E109CBD52C40090C03EF7DA7AAD529A526668EF'){
   Copy-Item (Join-Path $d.FullName 'scripts/review.py') $prev -Force
   Write-Host '已更新旧版默认模型为 Carbon High'
  }
 }
 if(Test-Path $dest){Write-Host "保留已有目录 $dest";continue}
 Move-Item -LiteralPath $d.FullName -Destination $dest
 $n++
}
if(!(Get-ChildItem $stage -Force)){[IO.Directory]::Delete($stage)}
else{Write-Host "冲突项的新版本保留在 $stage"}
Write-Host "新增 $n 个目录。请重启 Codex，在插件页检查 Canva、Firecrawl、GitHub。"
$review="$root\dual-ai-research\scripts\review.py"
if((Get-Content $review -Raw) -notmatch 'gemini-4-carbon-high'){throw '已有协同脚本不是 Carbon High，请检查冲突项'}
if($TestRoot){return}
$py='python.exe'
if(!(Get-Command $py -ErrorAction SilentlyContinue) -or (Get-Command $py).Source -like '*WindowsApps*'){
 if(Get-Command py.exe -ErrorAction SilentlyContinue){$py='py.exe'}
 elseif(Get-Command winget.exe -ErrorAction SilentlyContinue){
 winget.exe install --id Python.Python.3.12 -e --scope user --source winget
 $py="$env:LOCALAPPDATA\Programs\Python\Python312\python.exe"
 }else{throw '请安装 Python 3.10+ 并加入 PATH，再运行本程序'}
}
& $py -c "import sys; assert sys.version_info >= (3,8)"
if($LASTEXITCODE){throw '请检查 Python 3 环境'}
$agy="$env:LOCALAPPDATA\agy\bin\agy.exe"
if(!(Test-Path $agy)){
 $platform=if($env:PROCESSOR_ARCHITECTURE -eq 'ARM64'){'windows_arm64'}else{'windows_amd64'}
 $m=Invoke-RestMethod "https://antigravity-cli-auto-updater-974169037036.us-central1.run.app/manifests/$platform.json"
 if($m.url -notlike 'https://*'){throw '下载地址异常'}
 $tmp=Join-Path $env:TEMP ("agy-"+[guid]::NewGuid()+".exe")
 Invoke-WebRequest -UseBasicParsing $m.url -OutFile $tmp
 $sig=Get-AuthenticodeSignature $tmp
 if($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notmatch 'CN=Google LLC,'){throw 'Google 签名校验失败，已停止'}
 New-Item -ItemType Directory -Force -Path (Split-Path $agy) | Out-Null
 Move-Item -LiteralPath $tmp -Destination $agy
}
& $agy --version
$models=& $agy models
if(!($models -match 'gemini-4-carbon-high')){
 & $agy login
 $models=& $agy models
}
if(!($models -match 'gemini-4-carbon-high')){throw '账号未返回 Carbon High，请检查登录和套餐'}
Write-Host '正在测试一次 Carbon High'
& $py $review "$PSScriptRoot\test.txt"
if($LASTEXITCODE){throw '联动测试未通过，请检查网络和账号额度'}
Write-Host '已收到模型回复。正确答案为秩 1。'
