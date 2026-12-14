/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P01 奇数の和

1 + 3 + 5 + … + (2n − 1) = n² を示してください。

## Lean での書き方

`Finset.range n` は {0, 1, …, n − 1} という有限集合です。
i = 0 のとき 2i + 1 = 1、i = n − 1 のとき 2i + 1 = 2n − 1 なので、
左辺は 1 から 2n − 1 までの奇数の和になります。

ヒント: `Hints/P01_OddSum.md`
-/

namespace P01

theorem odd_sum (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  sorry

end P01
