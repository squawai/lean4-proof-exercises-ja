/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P06 n² と 2ⁿ（解答）

## 高校での証明

n = 4 から始める帰納法です。
n = 4 のとき、16 ≤ 16 です。
n（≥ 4）のとき n² ≤ 2ⁿ が成り立つとすると、
(n + 1)² = n² + 2n + 1 ≤ 2n² ≤ 2 · 2ⁿ = 2ⁿ⁺¹ です。
途中の n² + 2n + 1 ≤ 2n² は、n² − 2n − 1 ≥ 0 のことで、n ≥ 4 なら成り立ちます。
-/

namespace P06

theorem square_le_pow (n : ℕ) (h : 4 ≤ n) : n ^ 2 ≤ 2 ^ n := by
  -- `Nat.le_induction` は、0 ではなく 4 から始める帰納法です。
  -- `base` が n = 4 の場合、`succ n hn ih` が n + 1 の場合で、
  -- `hn` は 4 ≤ n、`ih` は帰納法の仮定 n ^ 2 ≤ 2 ^ n です。
  induction n, h using Nat.le_induction with
  | base =>
    -- `norm_num` は、数の計算で閉じる命題を閉じます。4 ^ 2 ≤ 2 ^ 4 を計算します。
    norm_num
  | succ n hn ih =>
    -- 2 ^ (n + 1) を 2 * 2 ^ n に直しておきます。
    -- `rw [pow_succ]` だと、(n + 1) ^ 2 のほうが先に書き換わってしまうので、
    -- 書き換えたい等式を `have` で作ってから使います。
    have h2 : 2 ^ (n + 1) = 2 * 2 ^ n := by ring
    rw [h2]
    -- 残るのは (n + 1) ^ 2 ≤ 2 * 2 ^ n です。
    -- `nlinarith` が、`hn` どうしの積などを使って導きます。
    nlinarith

end P06
