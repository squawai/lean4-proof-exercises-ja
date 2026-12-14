/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P07 部分分数で消える和（解答）

## 高校での証明

1/(k(k + 1)) = 1/k − 1/(k + 1) と分けると、隣どうしが消えて
1 − 1/(n + 1) = n/(n + 1) が残ります。

Lean では、この「消える」様子を直接書くより、帰納法で示すほうが短く済みます。
n + 1 のときは、n/(n + 1) + 1/((n + 1)(n + 2)) = (n + 1)/(n + 2) を確かめれば十分です。

## この問題の難しさ

数学は P01 と同じ帰納法ですが、Lean では「自然数を実数として扱う」作業が加わります。
ここがエンジニアのつまずきやすいところです。
-/

namespace P07

theorem telescoping (n : ℕ) :
    ∑ k ∈ Finset.range n, (1 : ℝ) / ((k + 1) * (k + 2)) = n / (n + 1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih]
    -- ここでゴールには、`((n + 1 : ℕ) : ℝ)` のように
    -- 「自然数の n + 1 を実数に変換したもの」が現れます。
    -- `push_cast` は、これを `(n : ℝ) + 1` のように、変換を内側へ押し込みます。
    push_cast
    -- `field_simp` は、分母が 0 でないことを確かめながら、分母を払います。
    -- n ≥ 0 なので n + 1 や n + 2 が 0 でないことは、自動で確かめられます。
    field_simp
    -- 分母を払ったあとの多項式の等式を `ring` で閉じます。
    ring

end P07
