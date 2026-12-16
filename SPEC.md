# 靜謐牌卡手札（Oracle Deck App）系統設計規格書（SPEC.md）

## 1. 專案目標與架構原則
- **定位**：個人每日自我覺察與盲點探索工具（結合「每日彩虹卡」與「塔羅雙軌解惑」）。
- **技術棧**：純前端零後端依賴（HTML5 + Tailwind CSS CDN + Vanilla ES6 JS + LocalStorage），可直接部署於 GitHub Pages 或 Netlify。
- **視覺規範**：曜石金箔（Obsidian & Gold Leaf）風格 — 純粹曜石黑底色（`#070709`）、極暗碳黑面板（`#0e0e12`）搭配 `1px` 香檳金邊框（`rgba(212, 175, 55, 0.25)`）、溫潤象牙白文字（`#f5f2eb`）、雙層細金線星芒羅盤卡背與 CSS 3D 物理翻牌動效。

## 2. 標準目錄結構
```text
oracle-deck-app/
├── index.html              # 主應用程式（含 3 大分頁與自動資料庫偵測）
├── SPEC.md                 # 本系統規格書（Antigravity 維護基準）
├── data/
│   ├── tarot_78.json       # 78 張偉特塔羅繁體中文雙軌資料庫（id 0~77）
│   └── rainbow_245.json    # 245 句彩虹卡七脈輪肯定句與教練提問資料庫（id 1~245，7 色各 35 句）
└── assets/
    └── tarot/              # 78 張塔羅牌圖檔（統一命名：./assets/tarot/${card.code}.jpg，即 ar00.jpg ~ pe14.jpg）
```

## 3. 塔羅雙牌面切換器規格
- **切換位置**：位於「塔羅解惑」分頁控制面板右上角及抽牌結果工具列旁，採用香檳金細框（`1px solid rgba(212, 175, 55, 0.35)`）雙段膠囊按鈕：`✦ 曜石幾何` 與 `🖼 古典牌畫`。
- **偏好持久化**：使用 `localStorage` 鍵值 `oracle_tarot_style` 儲存使用者偏好（`geometric` 或 `classic`）。
- **即時切換與容錯**：
  - 切換時維持已抽出的牌陣內容、翻牌狀態與正逆位不變，即時更新視覺呈現。
  - 「古典牌畫」模式加高卡牌容器（`h-[26rem]`），圖片以 `object-contain` 完整呈現不裁切並套用微復古暖色濾鏡（`sepia-[.12] contrast-[1.05]`），讀取路徑為 `./assets/tarot/${card.code}.jpg`；若圖檔載入失敗則自動優雅降級為「曜石幾何」卡面。
