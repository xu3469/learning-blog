---
title: 我的 DevOps 學習筆記
publish: true
---

[[#📚 每日課程筆記|按日期找課程]]　·　[[#📖 技術主題分類|按主題複習]]　·　[[#📝 實作紀錄|看實作步驟]]

<!-- public-catalog:start -->

## 📚 每日課程筆記

**[[course-2026-12-30|2026-12-30 AWS 課程筆記｜Amazon RDS 完整生命週期與維運實戰]]**　2026/12/30\
以 100 萬筆課程評論網站為情境，從 VPC 隔離、搬遷、最小權限與索引調校，走到 PITR 救援、監控、唯讀複本與安全清理。

**[[course-2026-12-28|2026-12-28 AWS 課程筆記｜資料庫、容器部署與雲端維運]]**　2026/12/28\
從資料庫連線、索引與備份，走到容器部署，再用玩家連不上遊戲的案例練習查證。

**[[course-2026-12-24|2026-12-24 AWS 課程筆記｜課程回顧與 CloudFormation 實戰架構]]**　2026/12/24\
整合 AWS 基礎架構與監控、DevSecOps 靜態掃描流程、CloudFormation 與 IaC 變更路徑，並整理 39 個核心專有名詞對照。

**[[course-2026-12-21|2026-12-21 AWS 課程筆記｜黑板架構與運作流程]]**　2026/12/21\
從私有 EC2 如何連上網際網路，讀懂 IAM、VPC 與儲存服務的分工，再用網站斷線的例子區分監控、稽核與災難復原。

**[[course-2026-12-18|2026-12-18 DevOps 課程筆記｜用 Docker Compose 與 Prometheus 監控 Nginx]]**　2026/12/18\
從 Nginx 狀態頁追到 Prometheus 查詢，讀懂每秒 0.2 次請求的來源，再用停站與流量暴增兩個情境練習判讀告警。

**[[course-2026-12-17|2026-12-17 DevOps 課程筆記｜Docker 基礎與實戰個人學習筆記]]**　2026/12/17\
從 Nginx 首頁練習容器與掛載，用多階段建置打包 Quartz 網站，再透過 Docker Hub 交付映像檔、用 Compose 管理寫作環境。

**[[course-2026-12-16|2026-12-16 DevOps 課程筆記｜學習部落格核心觀念與完整流程]]**　2026/12/16\
跟著一篇 Markdown 從本機走到 GitHub Pages，對照建置與測試失敗的紀錄，再用分支、PR 和衝突解法練習協作。

**[[course-2026-12-14|2026-12-14 DevOps 課程筆記｜從一篇筆記到一個看得到的網站]]**　2026/12/14\
用部落格實作讀懂 Git 版本、GitHub 協作、Quartz 建置與 Pages 部署。

## 📖 技術主題分類

- **知識管理**　[[course-2026-12-14|2026-12-14 DevOps 課程筆記｜從一篇筆記到一個看得到的網站]]、[[knowledge-management|如何整理文章與引用來源]]
- **網頁與網址**　[[reading-a-url|看懂 HTTPS、路徑與查詢參數]]
- **寫作與發布**　[[writing-workflow|用 Obsidian 整理草稿與標籤]]
- **AWS**　[[course-2026-12-30|2026-12-30 AWS 課程筆記｜Amazon RDS 完整生命週期與維運實戰]]、[[course-2026-12-28|2026-12-28 AWS 課程筆記｜資料庫、容器部署與雲端維運]]、[[course-2026-12-24|2026-12-24 AWS 課程筆記｜課程回顧與 CloudFormation 實戰架構]]、[[course-2026-12-21|2026-12-21 AWS 課程筆記｜黑板架構與運作流程]]
- **CI/CD**　[[course-2026-12-24|2026-12-24 AWS 課程筆記｜課程回顧與 CloudFormation 實戰架構]]、[[course-2026-12-16|2026-12-16 DevOps 課程筆記｜學習部落格核心觀念與完整流程]]
- **cloudformation**　[[course-2026-12-24|2026-12-24 AWS 課程筆記｜課程回顧與 CloudFormation 實戰架構]]
- **database**　[[course-2026-12-30|2026-12-30 AWS 課程筆記｜Amazon RDS 完整生命週期與維運實戰]]、[[course-2026-12-28|2026-12-28 AWS 課程筆記｜資料庫、容器部署與雲端維運]]
- **DevOps**　[[course-2026-12-18|2026-12-18 DevOps 課程筆記｜用 Docker Compose 與 Prometheus 監控 Nginx]]、[[course-2026-12-17|2026-12-17 DevOps 課程筆記｜Docker 基礎與實戰個人學習筆記]]、[[course-2026-12-16|2026-12-16 DevOps 課程筆記｜學習部落格核心觀念與完整流程]]、[[course-2026-12-14|2026-12-14 DevOps 課程筆記｜從一篇筆記到一個看得到的網站]]
- **Docker**　[[course-2026-12-28|2026-12-28 AWS 課程筆記｜資料庫、容器部署與雲端維運]]、[[course-2026-12-18|2026-12-18 DevOps 課程筆記｜用 Docker Compose 與 Prometheus 監控 Nginx]]、[[course-2026-12-17|2026-12-17 DevOps 課程筆記｜Docker 基礎與實戰個人學習筆記]]
- **Git**　[[course-2026-12-16|2026-12-16 DevOps 課程筆記｜學習部落格核心觀念與完整流程]]、[[course-2026-12-14|2026-12-14 DevOps 課程筆記｜從一篇筆記到一個看得到的網站]]、[[learning-2026-12-14|GitHub 已收到文章，為什麼網站還看不到？]]
- **GitHub Actions**　[[learning-2026-12-14|GitHub 已收到文章，為什麼網站還看不到？]]
- **GitHub Pages**　[[learning-2026-12-14|GitHub 已收到文章，為什麼網站還看不到？]]
- **Linux**　[[course-2026-12-17|2026-12-17 DevOps 課程筆記｜Docker 基礎與實戰個人學習筆記]]
- **networking**　[[course-2026-12-21|2026-12-21 AWS 課程筆記｜黑板架構與運作流程]]
- **prometheus**　[[course-2026-12-18|2026-12-18 DevOps 課程筆記｜用 Docker Compose 與 Prometheus 監控 Nginx]]
- **rds**　[[course-2026-12-30|2026-12-30 AWS 課程筆記｜Amazon RDS 完整生命週期與維運實戰]]

## 📝 實作紀錄

**[[learning-2026-12-14|GitHub 已收到文章，為什麼網站還看不到？]]**　2026/12/14\
從一次部署失敗學會檢查 Git 暫存區、比對提交編號，再到 GitHub Pages 驗收文章。

**[[reading-a-url|如何讀懂網址？從部落格連結看懂 URL]]**　2026/12/14\
用一個部落格網址，分辨 HTTPS、網域、路徑、查詢參數與片段。

**[[writing-workflow|從草稿到發布]]**　2026/12/14\
從 Obsidian 寫作、整理參考資料，到審閱並發布文章。

<!-- public-catalog:end -->
