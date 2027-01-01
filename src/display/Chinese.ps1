$ErrorActionPreference='Stop'
if(Get-Process ProjectZomboid64,ProjectZomboid32 -ErrorAction SilentlyContinue){throw '請先退出遊戲。'}
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Web.Extensions
$dlg=New-Object Windows.Forms.OpenFileDialog
$dlg.Title='請選遊戲資料夾中的 ProjectZomboid64.json'
$dlg.Filter='ProjectZomboid64.json|ProjectZomboid64.json'
if($dlg.ShowDialog() -ne 'OK'){return}
$file=$dlg.FileName
$game=Split-Path $file
if((Split-Path $file -Leaf) -ne 'ProjectZomboid64.json' -or !(Test-Path -LiteralPath (Join-Path $game 'ProjectZomboid64.exe'))){throw '找不到遊戲'}
$src=Join-Path (Split-Path (Split-Path $game)) 'workshop\content\108600\3822634333\mods\ViewpointI18n\42\media\vpi18n'
$dest=Join-Path $env:USERPROFILE 'Zomboid\TWzzz3D-I18n'
$utf=New-Object System.Text.UTF8Encoding($false,$true)
$j=New-Object System.Web.Script.Serialization.JavaScriptSerializer
$s=[IO.File]::ReadAllText($file,$utf)
$arg='-Dvpi18n.dir='+$dest.Replace('\','/')
$old=@($j.DeserializeObject($s)['vmArgs']|Where-Object {$_ -like '-Dvpi18n.dir=*'})
if($old.Count -gt 0 -and $old[0] -ne $arg){throw '已有自訂翻譯路徑，已保留原設定。'}
if(!(Test-Path -LiteralPath (Join-Path $src 'lang\zh-TW.json'))){throw '找不到工坊 ViewpointI18n，請確認已完成下載。'}
if([Windows.Forms.MessageBox]::Show('複製繁中介面到個人 Zomboid 資料夾，並在遊戲啟動檔新增翻譯路徑？','TWzzz3D','YesNo') -ne 'Yes'){return}
if(!$old.Count){$s=[regex]::Replace($s,'(\x22vmArgs\x22\s*:\s*\[)',('$1'+$j.Serialize($arg)+','))}
if($j.DeserializeObject($s)['vmArgs'] -notcontains $arg){throw '啟動檔格式不符'}
$target=Join-Path $dest 'media\vpi18n'
New-Item -ItemType Directory -Force -Path $target|Out-Null
foreach($n in 'lang','fonts','font-extra.json'){Copy-Item -LiteralPath (Join-Path $src $n) -Destination $target -Recurse -Force}
$f=Join-Path $target 'lang\zh-TW.json'
$data=$j.DeserializeObject([IO.File]::ReadAllText($f,$utf))
$patch=$j.DeserializeObject([IO.File]::ReadAllText((Join-Path $env:TWROOT 'prompts.json'),$utf))
foreach($k in $patch.Keys){if(!$data['exact'].ContainsKey($k) -or !$data['exact'][$k]){$data['exact'][$k]=$patch[$k]}}
[IO.File]::WriteAllText($f,$j.Serialize($data),$utf)
if(!$old.Count){[IO.File]::WriteAllText($file,$s,$utf)}
Write-Host '已套用附加元件繁中提示。'
