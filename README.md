# session backup

備份 Claude Code 的 session 資料：把 `~/.claude/projects`（各專案的對話紀錄與 memory）複製到此專案的 `projects/`。

## 用法

```bash
./copy-sessions.sh -n               # 只預覽，不實際複製
./copy-sessions.sh                  # 複製到 <此專案>/projects
./copy-sessions.sh [-n] 來源 目的地   # 自訂路徑
```

需要 `rsync`。

## 備份規則

- 同名但內容不同的檔案會被來源版本覆蓋，不保留舊版本。
- 來源已刪除的檔案仍會留在備份中。
- 不複製 `.DS_Store`。
- 只備份 `~/.claude/projects`，不含 `~/.claude/plans`、`~/.claude/history.jsonl` 等其他資料。

## 注意

對話紀錄可能含有 API key、程式碼等敏感內容。推送到遠端前，請先確認 `projects/` 是否該納入 git。
