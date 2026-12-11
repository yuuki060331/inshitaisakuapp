param(
  [string]$Msg = "update: index.html"
)
$ErrorActionPreference = "Stop"

if (Get-Command node -ErrorAction SilentlyContinue) {
  node -e '
  const fs = require("fs");
  const html = fs.readFileSync("index.html", "utf8");
  const scripts = [...html.matchAll(/<script>([\s\S]*?)<\/script>/g)].map(m => m[1]);
  const mainJs = scripts.sort((a,b) => b.length - a.length)[0];
  new Function(mainJs);
  console.log("JS syntax OK");
  '
  if ($LASTEXITCODE -ne 0) {
    Write-Error "JS構文エラーが見つかったため push を中止しました。"
    exit 1
  }
}

git add index.html
git commit -m $Msg
git push
Write-Host "Pushed! 1〜2分で https://yuuki060331.github.io/inshitaisakuapp/ に反映されます。" -ForegroundColor Green
