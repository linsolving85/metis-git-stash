#!/bin/sh
# 建置時以 student 身分執行：建立社團網站專案，並留下 3 筆暫存（stash）。
# 第 1 題答案在 Patty 那筆暫存的 index.html 變更裡；第 2 題答案在同一筆暫存的「新檔案」裡，
# 要 git stash pop 才會回來。答案只存在 Git 的物件裡，grep 搜不到。
set -e
cd /home/student
mkdir club-website
cd club-website
git init -q -b main

at() {  # at <時間>：之後的提交、暫存都用這個時間
  export GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1"
}
c() { git -c commit.gpgsign=false commit -q -m "$1"; }

at "2026-12-01T20:00:00+08:00"
cat > index.html <<'TXT'
<!doctype html>
<html lang="zh-Hant">
<head><meta charset="utf-8"><title>資訊社</title><link rel="stylesheet" href="style.css"></head>
<body>
<h1>資訊社</h1>
<p>每週三晚上社課，地點：資訊大樓 305。</p>
<h2>最新公告</h2>
<ul>
<li>12/03 社課：Git 入門</li>
</ul>
</body>
</html>
TXT
cat > style.css <<'TXT'
body { font-family: sans-serif; max-width: 720px; margin: auto; }
h1 { color: #2b6cb0; }
TXT
cat > README.md <<'TXT'
# 資訊社網站
社團官網，介紹社課與活動。
TXT
git add . && c "建立社團網站"
at "2026-12-08T21:00:00+08:00"
sed -i 's#<li>12/03 社課：Git 入門</li>#<li>12/03 社課：Git 入門</li>\n<li>12/10 社課：分支與合併</li>#' index.html
git add . && c "新增 12/10 社課公告"

# 暫存 1（最舊，干擾）：README 隨手改的，不要了
at "2026-12-12T19:10:00+08:00"
echo "（這段之後再寫）" >> README.md
git -c commit.gpgsign=false stash push -q -m "舊的：README 隨手改，不要了"

# 暫存 2（Patty 的，答案在這筆）：首頁公告寫到一半＋還沒加入 Git 的海報文案
at "2026-12-15T20:40:00+08:00"
sed -i 's#<li>12/10 社課：分支與合併</li>#<li>12/10 社課：分支與合併</li>\n<li>12/20 期末成果發表會（寫到一半）</li>\n<!-- 草稿確認碼：metis{c3Rhc2hfc2F2ZXNfeW91cl93b3Jr} -->#' index.html
cat > 成果發表會海報.txt <<'TXT'
資訊社期末成果發表會
時間：12/20（六）14:00
地點：資訊大樓 305
海報確認碼：metis{cG9wX2JyaW5nc19pdF9iYWNr}
TXT
git -c commit.gpgsign=false stash push -q -u -m "開會前：成果發表會公告寫到一半"

# 暫存 3（最新，干擾）：測試亂改的 CSS
at "2026-12-15T21:30:00+08:00"
echo "h1 { color: hotpink; }  /* 測試看看 */" >> style.css
git -c commit.gpgsign=false stash push -q -m "測試：亂改的 CSS"
