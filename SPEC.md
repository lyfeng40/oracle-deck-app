# 靜謐牌卡手札（Oracle Deck App）系統設計規格書（SPEC.md）

## 1. 專案目標與架構原則
- **定位**：個人每日自我覺察與盲點探索工具（結合「每日彩虹卡」、「塔羅雙軌解惑」與可擴充神諭牌組）。
- **技術棧**：純前端零後端依賴（HTML5 + Tailwind CSS CDN + Vanilla ES6 JS + LocalStorage），可直接部署於 GitHub Pages 或 Netlify。
- **視覺規範**：曜石金箔（Obsidian & Gold Leaf）風格 — 純粹曜石黑底色（`#070709`）、極暗碳黑面板（`#0e0e12`）搭配 `1px` 香檳金邊框（`rgba(212, 175, 55, 0.25)`）、溫潤象牙白文字（`#f5f2eb`）、雙層細金線星芒羅盤卡背與 CSS 3D 物理翻牌動效。

## 2. 標準目錄結構
```text
oracle-deck-app/
├── index.html                  # 主應用程式（含 4 大分頁、多牌組載入器與列印手冊）
├── SPEC.md                     # 本系統規格書（Antigravity 維護基準）
├── data/
│   ├── decks_manifest.json     # 多牌組總目錄註冊表
│   ├── tarot_78.json           # 78 張偉特塔羅繁體中文雙軌資料庫（id 0~77）
│   └── rainbow_245.json        # 245 句彩虹卡七脈輪肯定句與教練提問資料庫（id 1~245，7 色各 35 句）
└── assets/
    └── tarot/                  # 78 張塔羅牌圖檔（統一命名：./assets/tarot/${card.code}.jpg，即 ar00.jpg ~ pe14.jpg）
```

## 3. 塔羅雙牌面切換器規格
- **切換位置**：位於「塔羅解惑」分頁控制面板右上角及抽牌結果工具列旁，採用香檳金細框（`1px solid rgba(212, 175, 55, 0.35)`）雙段膠囊按鈕：`✦ 曜石幾何` 與 `🖼 古典牌畫`。
- **偏好持久化**：使用 `localStorage` 鍵值 `oracle_tarot_style` 儲存使用者偏好（`geometric` 或 `classic`）。
- **即時切換與容錯**：
  - 切換時維持已抽出的牌陣內容、翻牌狀態與正逆位不變，即時更新視覺呈現。
  - 「古典牌畫」模式加高卡牌容器（`h-[26rem]`），圖片以 `object-contain` 完整呈現不裁切並套用微復古暖色濾鏡（`sepia-[.12] contrast-[1.05]`），讀取路徑為 `./assets/tarot/${card.code}.jpg`；若圖檔載入失敗則自動優雅降級為「曜石幾何」卡面。

## 4. 牌義手冊分頁與列印 PDF 規格
- **百科與指南**：第 4 分頁「牌義手冊」直接讀取 `tarotDeck` 與 `rainbowDeck`，上方提供抽牌儀式、正逆位雙軌解讀原則與 AI 教練追問指南。
- **即時檢索與篩選**：支援關鍵字即時搜尋，並可切換「全部 / 塔羅 78 張 / 彩虹 245 句」與子分類篩選（塔羅：大阿爾克那、火／水／風／土四元素；彩虹：紅／橙／黃／綠／藍／靛／紫七脈輪）。
- **列印 / 匯出 PDF（`@media print`）**：點擊右上角「🖨 列印 / 匯出 PDF 手冊」觸發 `window.print()`，自動隱藏導覽列、按鈕與搜尋列，切換為省墨白底黑字排版並於每張牌義區塊套用 `break-inside: avoid` 自動分頁。

## 5. 多牌組通用擴充架構（`decks_manifest.json`）
`index.html` 啟動時會優先讀取 `data/decks_manifest.json` 註冊表。未來如需新增自訂牌組（例如人類圖 64 閘門卡、OH 卡、植物精靈卡），只需完成以下兩步驟，重新整理網頁即可自動出現新分頁並支援抽牌、翻牌、心理教練提問、自動寫入覺察日記與一鍵複製給 Gemini：

### 步驟一：在 `data/` 放入自訂牌卡 JSON（例如 `data/plant_spirits.json`）
每張牌卡物件使用以下標準欄位範本（陣列格式）：
```json
[
  {
    "id": 1,
    "category": "靜心與扎根",
    "title": "雪松（Cedar）",
    "meaning": "象徵在變動之中保持內在骨幹與穩定的邊界，不隨外界風向輕易動搖。",
    "coaching_prompt": "此時此刻，哪一項原則是你最想穩穩守住、不需要對任何人妥協的？"
  }
]
```
> 欄位說明：`id`（數字編號）、`category`（分類標籤）、`title`（牌卡名稱或核心肯定句）、`meaning`（牌義或訊息說明）、`coaching_prompt`（溫暖務實的心理教練提問）。

### 步驟二：在 `data/decks_manifest.json` 的 `decks` 陣列登記一行設定
```json
{
  "id": "plant_spirits",
  "name": "植物精靈",
  "full_name": "植物精靈覺察指引卡",
  "icon": "🌿",
  "type": "oracle",
  "data_file": "./data/plant_spirits.json",
  "description": "來自森林的植物能量訊息與日常行動校準",
  "enabled": true
}
```
> 只要 `enabled` 為 `true` 且未設定 `built_in_tab: true`，應用程式即會自動掛載該牌組的導覽分頁與 3D 翻牌互動介面。
