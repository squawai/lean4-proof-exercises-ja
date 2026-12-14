/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P04 相加平均と相乗平均（解答）

## 高校での証明

両辺とも 0 以上なので、2 乗して比べてよいです。
((a + b) / 2)² − ab = (a − b)² / 4 ≥ 0 なので、ab ≤ ((a + b) / 2)² です。
-/

namespace P04

theorem am_gm (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : Real.sqrt (a * b) ≤ (a + b) / 2 := by
  -- `Real.sqrt_le_left` は「0 ≤ y なら、√x ≤ y と x ≤ y ^ 2 は同値」です。
  -- 高校の証明の「2 乗して比べる」に当たります。
  -- 同値の書き換えにも `rw` を使えます。
  -- 条件 0 ≤ (a + b) / 2 は、`by linarith` でその場で示して渡します。
  -- `linarith` は、仮定を足し合わせて導ける一次の不等式を閉じます。
  rw [Real.sqrt_le_left (by linarith)]
  -- 残るのは a * b ≤ ((a + b) / 2) ^ 2 です。P02・P03 と同じ形です。
  nlinarith [sq_nonneg (a - b)]

end P04
