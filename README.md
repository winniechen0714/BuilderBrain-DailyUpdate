# BuilderBrain-DailyUpdate

每天自動更新 [maiagent-builder-brain](https://github.com/Playma-Co-Ltd/maiagent-builder-brain) 所有 submodule 至最新 `main` branch。

## 包含腳本

| 檔案 | 說明 |
|------|------|
| `update-submodules.bat` | Windows 批次腳本，自動 pull 所有 10 個 submodule |

## Submodules 清單

| Submodule | Repository |
|-----------|------------|
| maiagent-django | Playma-Co-Ltd/maiagent-django |
| maiagent-admin-vue | Playma-Co-Ltd/maiagent-admin-vue |
| maiagent-vue | Playma-Co-Ltd/maiagent-vue |
| maiagent-admin-prototyping | Playma-Co-Ltd/maiagent-admin-prototyping |
| maiagent-mcp | Playma-Co-Ltd/maiagent-mcp |
| maiagent-django-fixtures | Playma-Co-Ltd/maiagent-django-fixtures |
| maiagent-tech-gitbook | Playma-Co-Ltd/maiagent-tech-gitbook |
| maiagent-user-guide-gitbook | Playma-Co-Ltd/maiagent-user-guide-gitbook |
| maiagent-release-note-gitbook | Playma-Co-Ltd/maiagent-release-note-gitbook |
| maiagent-api-docs-gitbook | Playma-Co-Ltd/maiagent-api-docs-gitbook |

## 使用方式

### 手動執行
直接雙擊 `update-submodules.bat`，腳本會自動執行以下步驟：
1. 更新 builder-brain 主 repo（`git pull origin main`）
2. 更新所有 submodule 至最新 main（`git submodule update --remote --merge`）

### 自動排程（Windows 工作排程器）
已設定 Windows Task Scheduler 每天 **09:00** 自動執行：

- 任務名稱：`BuilderBrain-DailyUpdate`
- 執行時間：每天 09:00
- 執行腳本：`update-submodules.bat`

#### 手動新增排程
```cmd
schtasks /create /tn "BuilderBrain-DailyUpdate" /tr "C:\path\to\update-submodules.bat" /sc daily /st 09:00 /f
```

## 前置需求

- Git（需加入 PATH）
- 已 clone `maiagent-builder-brain` 至 `C:\Users\c0985\OneDrive\Desktop\Myfolder\maiagent-builder-brain`
- 具有各 submodule repo 的讀取權限
