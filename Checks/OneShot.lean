/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# 1行の手では解けないことの検査

各問について、Mathlib の検索（`exact?`）や自動化のタクティクを1行だけ当て、
どれも証明を閉じられないことを確かめます。
`fail_if_success (t; done)` は、t で証明が閉じてしまったときにエラーになります。
したがって、このファイルのビルドが通れば、どの手でも解けなかったことになります。

最後の `sorry` は、検査のあとに残るゴールを閉じるためのものです。
このファイルでは「declaration uses 'sorry'」の警告が出ますが、想定どおりです。

Mathlib の版を上げたときに、どれかの問題が1行で解けるようになると、
このファイルのビルドが失敗して気づけます。
-/

-- `fail_if_success` の中の手は、リンターから「実行されない」と見なされるので、その警告を止める
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

-- P01
example (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  fail_if_success (exact?; done)
  fail_if_success (simp; done)
  fail_if_success (grind; done)
  sorry

-- P02
example (x y z : ℝ) : x * y + y * z + z * x ≤ x ^ 2 + y ^ 2 + z ^ 2 := by
  fail_if_success (exact?; done)
  fail_if_success (nlinarith; done)
  fail_if_success (positivity; done)
  fail_if_success (grind; done)
  sorry

-- P03
example (a b x y : ℝ) : (a * x + b * y) ^ 2 ≤ (a ^ 2 + b ^ 2) * (x ^ 2 + y ^ 2) := by
  fail_if_success (exact?; done)
  fail_if_success (nlinarith; done)
  fail_if_success (grind; done)
  sorry

-- P04
example (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : Real.sqrt (a * b) ≤ (a + b) / 2 := by
  fail_if_success (exact?; done)
  fail_if_success (nlinarith; done)
  fail_if_success (grind; done)
  sorry

-- P05
example (n : ℤ) : 6 ∣ n ^ 3 - n := by
  fail_if_success (exact?; done)
  fail_if_success (omega; done)
  fail_if_success (decide; done)
  fail_if_success (grind; done)
  sorry

-- P06
example (n : ℕ) (h : 4 ≤ n) : n ^ 2 ≤ 2 ^ n := by
  fail_if_success (exact?; done)
  fail_if_success (nlinarith; done)
  fail_if_success (omega; done)
  fail_if_success (grind; done)
  sorry

-- P07
-- `exact?` は外している。v4.36.0 では、上限を 4,000,000 heartbeats に上げても探索が終わらず
-- 上限切れになった（既定は 200,000）。上限切れはエラーで、`fail_if_success` では受け止められない。
-- 既定の上限で `exact?` を打っても証明は見つからない、という意味では「1行では解けない」に当たる。
example (n : ℕ) : ∑ k ∈ Finset.range n, (1 : ℝ) / ((k + 1) * (k + 2)) = n / (n + 1) := by
  fail_if_success (simp; done)
  fail_if_success (grind; done)
  sorry
