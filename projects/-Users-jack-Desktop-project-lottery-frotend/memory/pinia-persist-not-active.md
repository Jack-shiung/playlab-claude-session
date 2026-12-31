---
name: pinia-persist-not-active
description: store 的 persist 設定沒有作用——main.js 裝的是沒掛 persistedstate plugin 的 pinia，注單等狀態不會存進 localStorage
metadata:
  node_type: memory
  type: project
  originSessionId: acd5fb5c-acf3-40c5-ac43-a7c57e2268fb
  modified: 2026-11-27T08:30:13.401Z
---

`src/stores/index.ts` 建了一個 pinia 並掛上 `pinia-plugin-persistedstate`，但 `src/main.js` 用的是 `app.use(createPinia())`，另外建了一個沒掛 plugin 的實例。所以 app／account／lottery 三個 store 的 `persist` 設定實際上都沒有作用。2026-11-27 在瀏覽器實測：快速泰彩加注後，localStorage 裡沒有 `lottery`。`token`、`user` 等 key 是別的程式直接寫進去的。

**Why:** 2026-11-27 我只看到 `persist` 設定就判斷「注單會存進 localStorage」，因此替 O18 選了比較複雜的 B 案。Jack 指出錯誤後改回 A 案。

**How to apply:** 判斷「某個狀態會不會留存、會不會佔 localStorage」時，先確認 plugin 真的裝在 `main.js` 的 pinia 上，再到瀏覽器看 localStorage。如果有人把 `main.js` 改成用 `stores/index.ts` 的 pinia，三個 store 會同時開始持久化，這會改變全站行為，要特別提醒。
