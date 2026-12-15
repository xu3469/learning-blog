# 我的 DevOps 學習筆記

**[📚 進入學習部落格 →](https://xu3469.github.io/learning-blog/)**　查找每日課程筆記、技術主題與實作紀錄。

## 編寫環境

在 Windows 上用 Obsidian 寫作，讓 Codex 依 LLM Wiki 規則整理來源、標籤和交叉引用，再由 Quartz 5 產出 HTML。GitHub Actions 會在 `main` 更新時建置及發布網站，對 `main` 的 Pull Request 則會先驗證建置。

## 先開始寫

1. 在 Obsidian 選擇「開啟資料夾作為 Vault」，開啟這個專案的 `vault` 資料夾。
2. 到 `local/drafts/` 新增文章。若啟用 Obsidian 的核心外掛 Templates，可套用 `templates/article.md`。新草稿預設 `publish: false`。檔名用全站唯一的小寫英文，例如 `learning-git.md`，文章顯示標題填中文。
3. 將收集到的原始資料放到 `local/raw/`。可在這個 Codex 專案說「根據 AGENTS.md 收錄這份來源，更新標籤與相關主題」、「審查這篇草稿，整理可核對的來源和連結」，或「巡檢 Wiki」。知識索引和審稿結果會留在 `local/`。

同主題文章可共用 `tags`，例如 `knowledge-management`。文章內用 `[[knowledge-management|知識管理]]` 指向主題頁，用 `[[writing-workflow|從草稿到發布]]` 引用另一篇文章。Quartz 會建立標籤索引、反向連結、關聯圖和搜尋。這個專案內的 [AGENTS.md](AGENTS.md) 定義了 LLM Wiki 的收錄、查詢、巡檢與審稿方式。 [LLM Wiki 原文](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) · [Quartz 文件](https://quartz.jzhao.xyz/)

## 審閱、預覽與發布

1. 在 Obsidian 讀草稿和 `local/review/` 的審稿紀錄。已發布的文章可以複製到草稿區，以 `-revision` 結尾，核准後再更新原文章檔案，網址會沿用原檔名。需要公開的附件移入 `site/media/`，並在文章中嵌入。
2. 作者確認後，將 Markdown 移入 `site/posts/`，把 `publish` 改為 `true`。公開主題頁放在 `site/topics/`。可在 `site/index.md` 更新首頁的文章連結。
3. 在專案根目錄開啟 PowerShell。安裝 [Node.js 24 LTS](https://nodejs.org/)（含 npm）與 Git 後，執行以下命令，開啟 [本機預覽](http://localhost:8080/)。第一次會下載 Quartz 和依賴。加上 `-BuildOnly` 可只產出 HTML 到 `public/`。

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\preview.ps1
   ```

4. 確認首頁、文章、標籤、引用和附件都能開啟。Quartz 終端機會回報找不到的站內連結。檢查 `git status --short` 和 Git 差異後再提交。使用 Pull Request 時，可在合併前再看一次改動和建置結果。

`vault/local/` 的內容預設由 Git 忽略。網站只讀取 `vault/site/`，Markdown 需要 `publish: true` 才會輸出；進入公開 GitHub 儲存庫的 Markdown 原文與附件也會公開。草稿與私有附件請在審閱完成前留在 `local/`。 [Quartz 的發布篩選器](https://github.com/quartz-community/explicit-publish)

## 第一次連接 GitHub Pages

1. 在 GitHub 建立空儲存庫。GitHub Free 的 Pages 使用公開儲存庫。
2. 在專案根目錄執行以下命令，先將 `YOUR-USER/YOUR-REPO` 換成實際名稱。首次使用 Git 時，可先用 `git config user.name "你的名字"` 和 `git config user.email "你的提交信箱"` 設定此專案的提交者。若 `origin` 已存在，可先用 `git remote -v` 確認網址。

   ```powershell
   git add .
   git diff --cached --stat
   git commit -m "Initialize Obsidian Quartz blog"
   git branch -M main
   git remote add origin https://github.com/YOUR-USER/YOUR-REPO.git
   git push -u origin main
   ```

3. 到儲存庫的 **Settings → Pages**，把 **Source** 設為 **GitHub Actions**。若首次推送的部署已跑完，可在 **Actions → Build and deploy Quartz** 點 **Run workflow**。部署成功後從 **Settings → Pages** 開啟網站。 [GitHub Pages 文件](https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site) · [Quartz GitHub Action](https://quartz.jzhao.xyz/github-action)

站名目前是「知識筆記」，可在 `quartz.config.yaml` 更改 `pageTitle` 和 `pageTitleSuffix`，首頁文字在 `vault/site/index.md`。
