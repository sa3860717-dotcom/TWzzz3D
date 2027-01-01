$ErrorActionPreference='Stop'
$root=Join-Path $env:USERPROFILE 'Zomboid'
if(Get-Process ProjectZomboid64,ProjectZomboid32 -ErrorAction SilentlyContinue){throw '請先退出遊戲，再套用畫面設定。'}
$opt=Join-Path $root 'options.ini'
$vp=Join-Path $root 'viewpoint-live.properties'
if(!(Test-Path -LiteralPath $opt)){throw '請先啟動遊戲一次，進入主選單再退出。'}
$utf=New-Object System.Text.UTF8Encoding($false,$true)
function Merge-Profile($file,$lines){
 $s=''
 if(Test-Path -LiteralPath $file){$s=[IO.File]::ReadAllText($file,$utf)}
 $values=@{}
 foreach($line in $lines){$k,$v=$line -split '=',2;if($k){$values[$k]=$v}}
 $out=New-Object 'Collections.Generic.List[string]'
 foreach($line in ($s -split '\r?\n')){$k=($line -split '=',2)[0];if(!$values.ContainsKey($k)){$out.Add($line)}elseif($k -eq 'addons.active'){$values[$k]=(@(($values[$k] -split ',')+($line.Substring(14) -split ','))|Where-Object {$_}|Select-Object -Unique) -join ','}}
 foreach($line in $lines){$k=($line -split '=',2)[0];if($k){$out.Add($k+'='+$values[$k])}}
 return ($out -join [Environment]::NewLine).Trim()+[Environment]::NewLine
}
$lines=[IO.File]::ReadAllLines((Join-Path $env:TWROOT 'viewpoint-live.properties'),$utf)
if(Test-Path -LiteralPath (Join-Path $root 'viewpoint-shaderpacks\trueweathers\pack.properties')){$lines=$lines -replace '^graphics.pack=default$','graphics.pack=trueweathers'}
$res=[IO.File]::ReadAllLines((Join-Path $env:TWROOT 'display.txt'),$utf)
if(($res -join ',') -notin 'width=1920,height=1080,fullScreen=true,borderless=false','width=2560,height=1440,fullScreen=true,borderless=false'){throw '畫面設定檔有誤'}
$a=Merge-Profile $opt $res
$b=Merge-Profile $vp $lines
[IO.File]::WriteAllText($vp,$b,$utf)
[IO.File]::WriteAllText($opt,$a,$utf)
Write-Host '畫面設定已套用。首次啟動仍須自行確認附加元件權限。'
