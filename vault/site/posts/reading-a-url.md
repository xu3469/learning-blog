---
title: 如何讀懂網址？從部落格連結看懂 URL
date: 2026-12-14
description: 用一個部落格網址，分辨 HTTPS、網域、路徑、查詢參數與片段。
tags:
  - web-basics
  - knowledge-management
publish: true
---

平常點開連結時，我通常只看網頁標題。把網址拆開來看，就能知道瀏覽器要連到哪個網站、開啟哪一頁，有時還能看出它會跳到哪個段落。

## 拆開一個部落格網址

以第一篇文章的網址 `https://xu3469.github.io/learning-blog/posts/writing-workflow` 為例。

| 看到的部分 | 它代表什麼 |
| --- | --- |
| `https://` | 使用 HTTPS，瀏覽器與網站之間的連線會加密。 |
| `xu3469.github.io` | 網域名稱，指出瀏覽器要連到哪個網站。 |
| `/learning-blog/posts/writing-workflow` | 網站內的路徑，這裡指向學習部落格的第一篇文章。 |

## 問號和井字號怎麼讀？

- `?` 後面可以接查詢參數。例如 `?q=markdown` 傳入 `q` 和它的值 `markdown`，網站可以用它來帶入搜尋條件。參數的意思由網站決定。
- `#` 後面是片段。例如 `#references` 可以讓瀏覽器跳到同一頁中識別名稱是 `references` 的段落，前提是頁面有這個位置。

下次要分享連結時，我會先試著開啟它，再確認複製的是那一篇文章的完整網址。這樣別人就能直接讀到文章，省下從首頁再找一次的時間。

## 延伸閱讀

- [[writing-workflow|從草稿到發布]] 說明這個部落格的文章如何從 Obsidian 草稿變成網頁。
- [[learning-2026-12-14|GitHub 已收到文章，為什麼網站還看不到？]] 從 Git 暫存區一路查到正式網址，確認讀者看到的是哪一版。
