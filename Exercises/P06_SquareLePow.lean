/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P06 n² と 2ⁿ

4 以上の自然数 n について、n² ≤ 2ⁿ を示してください。

n = 3 のときは 9 > 8 なので成り立ちません。4 から始まることに意味があります。

ヒント: `Hints/P06_SquareLePow.md`
-/

namespace P06

theorem square_le_pow (n : ℕ) (h : 4 ≤ n) : n ^ 2 ≤ 2 ^ n := by
  sorry

end P06
