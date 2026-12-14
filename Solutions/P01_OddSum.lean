/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P01 奇数の和（解答）

## 高校での証明

n についての数学的帰納法です。
n = 0 のとき、左辺は空の和で 0、右辺も 0² = 0 です。
n のとき成り立つとすると、n + 1 のときの左辺は
(1 + 3 + … + (2n − 1)) + (2n + 1) = n² + 2n + 1 = (n + 1)² です。
-/

namespace P01

theorem odd_sum (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  -- `induction n with` は n についての帰納法です。
  -- `zero` が n = 0 の場合、`succ n ih` が n + 1 の場合で、`ih` が帰納法の仮定です。
  induction n with
  | zero =>
    -- `simp` は、登録された書き換え規則で式を簡単にします。
    -- 空の和が 0 になることと、0 ^ 2 = 0 が規則にあるので、これで閉じます。
    simp
  | succ n ih =>
    -- `rw [...]` は、等式を左から右への書き換えに使います。
    -- `Finset.sum_range_succ` は「n + 1 項の和 = n 項の和 + 最後の項」です。
    -- 続けて `ih` で、n 項の和を n ^ 2 に書き換えます。
    rw [Finset.sum_range_succ, ih]
    -- 残るのは n ^ 2 + (2 * n + 1) = (n + 1) ^ 2 です。
    -- `ring` は、展開すれば一致する等式を閉じます。
    ring

end P01
