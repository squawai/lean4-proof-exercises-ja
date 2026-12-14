/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P05 6 の倍数

どんな整数 n についても、n³ − n は 6 で割り切れることを示してください。

## Lean での書き方

`6 ∣ m` は「6 は m を割り切る」です。縦棒は `\mid` と打つと入力できます。
n を自然数 `ℕ` ではなく整数 `ℤ` にしているのは、自然数の引き算が
「0 より小さくなるときは 0」と決められていて、扱いが変わるためです。

ヒント: `Hints/P05_SixDvd.md`
-/

namespace P05

theorem six_dvd (n : ℤ) : 6 ∣ n ^ 3 - n := by
  sorry

end P05
