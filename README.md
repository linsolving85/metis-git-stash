# metis-git-stash

METIS 關卡：**Git 02｜寫到一半被叫走**

- 負責人：Patty
- 觀念：改到一半的東西可以用 git stash 收起來，之後再拿回來
- 練什麼：`git stash list`、`git stash show -p`、`git stash pop`（都是 `git stash` 一個指令）
- 難度／時間：簡單／5 分鐘
- 大小：2 題、4 步

## 映像
```
ghcr.io/linsolving85/metis-git-stash:v1.0.0
```
推 `v*` tag 由 GitHub Actions 建置。**第一次建置後到 GitHub → Packages 設成 Public。**

## 在關卡編輯器怎麼填

| 欄位 | 填什麼 |
|---|---|
| 關卡代碼 | git-stash |
| 標題 | Git｜寫到一半被叫走 |
| 難度／預估時間 | 簡單／5m |
| 標籤 | git, stash, beginner |
| 主機名稱／類型 | patty-laptop.local／Linux 主機 |
| 映像 | ghcr.io/linsolving85/metis-git-stash:v1.0.0 |
| 登入使用者／shell | student／/bin/bash（sudo、攻擊機都不勾） |

**任務說明**
```
Patty 正在寫社團網站的「期末成果發表會」公告，海報文案也寫好了，還沒提交就被叫去開會。她順手把改到一半的東西用 Git「先收起來」，開完會回來，檔案裡卻什麼都沒有。

Git 的暫存（stash）可以把改到一半的東西先收起來，工作資料夾會變回乾淨的樣子，之後再拿出來繼續改。

請用 Patty 的筆電 patty-laptop.local，找回她改到一半的公告和海報文案。

操作：走到電腦前按 E 開啟終端機，一開始就在專案資料夾 ~/club-website 裡。打指令前請切換成英文輸入法；畫面停住按 q，指令卡住按 Ctrl+C。
答案格式：metis{...}
```

**題目 01：找到 Patty 的暫存（40 分）**
- 說明：`輸入 git stash list 看看有哪些暫存，找出 Patty 開會前收起來的那筆，看它改了什麼。`
- 答案：`metis{c3Rhc2hfc2F2ZXNfeW91cl93b3Jr}`
- 提示 1（0.1）：`Patty 的暫存說明是「開會前：成果發表會公告寫到一半」，記下它前面的名稱 stash@{數字}。`
- 提示 2（0.3）：`輸入 git stash show -p stash@{1}，+ 開頭的行是當時加上的內容，答案在「草稿確認碼」後面。`

**題目 02：把改到一半的東西拿回來（60 分）**
- 說明：`把 Patty 那筆暫存拿回來，連還沒提交的海報文案一起找回來。`
- 答案：`metis{cG9wX2JyaW5nc19pdF9iYWNr}`
- 提示 1（0.1）：`git stash show -p 不會顯示還沒加入 Git 的新檔案，要把整筆暫存拿回來才看得到。`
- 提示 2（0.3）：`輸入 git stash pop stash@{1}，再輸入 ls，會多出一個海報檔案，用 cat *.txt 看內容，答案在「海報確認碼」後面。`

**參考解法**
```
git stash list                 # 3 筆暫存，Patty 的是 stash@{1}
git stash show -p stash@{1}    # 第 1 題：草稿確認碼
git stash pop stash@{1}        # 拿回來，多出海報文案
cat *.txt                      # 第 2 題：海報確認碼
```
干擾：`stash@{0}`（測試亂改的 CSS）和 `stash@{2}`（README 隨手改）都不是 Patty 要的。

**破關學習點**：改到一半要切去做別的事，用 git stash 收起來；回來用 git stash list 找、git stash pop 拿回來。還沒加入 Git 的新檔案要用 `git stash -u` 才會一起收。

## 地圖建議
- 一間「社辦」：起點、開啟入口電腦（連 `patty-laptop.local`）、便利貼「開會中，馬上回來 —— Patty」。
- 題目 01 綁通往會議室的門；題目 02 綁會議室裡的作答電腦（答對後開啟選「不開啟」）。

## 映像裡有什麼

| 路徑 | 用途 |
|---|---|
| `/home/student/club-website/` | 社團網站專案，有 2 筆提交、3 筆暫存，由 `build/make-repo.sh` 產生 |
| `/home/student/notes.txt`、`guide` | 任務說明、判讀說明（不自動印出） |

- 開終端機不印歡迎畫面，直接進入 `~/club-website`。
- 答案只存在 Git 的暫存物件裡，`grep -r metis` 搜不到。
- 暫存的順序固定：stash@{0} 測試 CSS、stash@{1} Patty、stash@{2} README。

## 本機確認
```
docker build -t metis-git-stash:dev .
docker run --rm -it -u student metis-git-stash:dev bash
```
