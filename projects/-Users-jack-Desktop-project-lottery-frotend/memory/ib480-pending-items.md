---
name: ib480-pending-items
description: IB-480 (PH close/half payout + 4D SET) 待辦，2026-10-16 收工時的狀態，下週接續
metadata:
  node_type: memory
  type: project
  originSessionId: 2b12ffe3-f6c6-4882-89ee-80acbbfb7983
  modified: 2026-10-16T10:01:06.183Z
---

IB-480 在 worktree `temp/newGames`、branch `feature/IB-480`。2026-10-16 收工時：

- 已 commit：`2604253`（PH 四玩法 close/half）、`5d3d491`（300049 前先 await refreshHotNumbers）、`8abb5e4`（KENO 賠率表 tab 切換整頁捲動）。後兩筆 message 都是 "fix something"，push 前要改。
- 未 commit：4D SET 那包（lottery.js、confirm.vue、ticket/detail/card.vue、rate/index.vue）。`.gitignore`、`components/base/router/index.vue` 是 Jack 本機改動，不能進 commit。
- 下週再說的項目：
  1. `components/tab/index.vue` 的 `disabledScrollIntoView`：`return` 要移到 `activeTab.value = nextIndex` 之後；prop 錯字 `defaul`。
  2. 其他 TabWrapper 使用處（info-popup、rate/keno/rate-tables、rule）同樣會整頁捲動，根治是改成只捲 wrapper 橫向。
  3. `removeClosedSelections` 已被 Jack 註解掉：註解掉的程式碼與 `closed-number-removed` i18n key 是否清掉。
  4. FanTan/KENO Combination 的 closed 列在購物車不能減金額（只能 ×），是否放寬成「只擋增加」。
- 待後端/PM：KENO Pick hotNumber 格式、4D SET hotNumber 是否等於 betNumber、`closed-number-cannot-select` 泰文、非 SET half 公式。

**Why:** Jack 說「下週再說」，這些是討論過但刻意延後的項目。
**How to apply:** 下週回到 IB-480 時先列出這份清單讓 Jack 挑；先確認 git 狀態是否已變。相關偏好見 [[jack-prefers-analysis-before-code]]、[[jack-review-wants-residual-findings]]。
