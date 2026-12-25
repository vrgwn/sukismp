# Mengubah side = "server" untuk 40 mod di pack SukiSMP, lalu packwiz refresh.
# Hanya mengedit file mods\<slug>.pw.toml di repo lokal. TIDAK ada git add/commit/push otomatis:
# periksa dulu hasil 'git diff --stat', baru push sendiri.
$repo = 'D:\V\Minecraft\SukiSMP\projects\sukismp'
$slugs = @(
  'minimotd','quiet-air','servux','servercore','c2me-fabric','invview','vanish','crashexploitfixer',
  'netherportalfix','leaves-be-gone','get-it-together-drops','rightclickharvest','create-nerfad',
  'biome-replacer','double-doors','railoptimization','create-fluid-burner','voice-chat-interaction',
  'create-fly-extra-recipes','alternate-current','invisible-frames-mod','mes-moogs-end-structures',
  'mns-moogs-nether-structures','mss-moogs-soaring-structures','moogs-voyager-structures',
  'moogs-structure-lib','structure-layout-optimizer','almanac','explorify','lmd','lib-5555ff',
  'polymer','structory','structory-towers','towns-and-towers','vmp-fabric','chunky','carpet',
  'carpet-tis-addition','just-enough-structures'
)
$utf8 = New-Object System.Text.UTF8Encoding($false)   # tanpa BOM
$ubah = 0; $sudah = 0; $masalah = @()
foreach ($s in $slugs) {
  $f = Join-Path $repo "mods\$s.pw.toml"
  if (-not (Test-Path -LiteralPath $f)) { $masalah += "TIDAK ADA FILE: $s"; continue }
  $t = [IO.File]::ReadAllText($f)
  if ($t -notmatch '(?m)^side\s*=\s*"[^"]*"') { $masalah += "TIDAK ADA BARIS side: $s"; continue }
  if ($t -match '(?m)^side\s*=\s*"server"') { $sudah++; continue }
  $baru = [regex]::Replace($t, '(?m)^side\s*=\s*"[^"]*"', 'side = "server"', 1)
  [IO.File]::WriteAllText($f, $baru, $utf8)
  $ubah++
}
Write-Host "Diubah: $ubah | Sudah server: $sudah | Masalah: $($masalah.Count) (dari $($slugs.Count))"
$masalah | ForEach-Object { Write-Host $_ -ForegroundColor Yellow }
if ($masalah.Count -gt 0) { Write-Host 'Ada masalah, packwiz refresh TIDAK dijalankan. Kirim output ini ke Claude.'; return }
Push-Location $repo
packwiz refresh
Write-Host '--- hasil git ---'
git status --short | Select-Object -First 5
git diff --stat | Select-Object -Last 3
Pop-Location
Write-Host 'Kalau jumlah file berubah = 40 (+ pack.toml dan index.toml), lanjut git add/commit/push.'
