/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P07 部分分数で消える和

1/(1·2) + 1/(2·3) + … + 1/(n(n+1)) = n/(n+1) を示してください。

## Lean での書き方

`k` は `Finset.range n` を動くので 0 から n − 1 までです。
そのため分母を (k + 1)(k + 2) と書いています。
`(1 : ℝ)` は「この 1 は実数」という指定です。これがないと自然数の割り算
（切り捨て）になり、1/2 が 0 になってしまいます。

ヒント: `Hints/P07_Telescoping.md`
-/

namespace P07

theorem telescoping (n : ℕ) :
    ∑ k ∈ Finset.range n, (1 : ℝ) / ((k + 1) * (k + 2)) = n / (n + 1) := by
  sorry

end P07
