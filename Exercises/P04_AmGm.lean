/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P04 相加平均と相乗平均

0 以上の実数 a, b について、√(ab) ≤ (a + b) / 2 を示してください。

## Lean での書き方

`Real.sqrt` は実数の平方根です。
「0 以上」という条件は、仮定 `ha : 0 ≤ a` と `hb : 0 ≤ b` として与えています。

ヒント: `Hints/P04_AmGm.md`
-/

namespace P04

theorem am_gm (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : Real.sqrt (a * b) ≤ (a + b) / 2 := by
  sorry

end P04
