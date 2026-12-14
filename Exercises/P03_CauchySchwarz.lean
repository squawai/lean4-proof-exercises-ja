/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P03 2次元のコーシー・シュワルツの不等式

実数 a, b, x, y について、(ax + by)² ≤ (a² + b²)(x² + y²) を示してください。

ヒント: `Hints/P03_CauchySchwarz.md`
-/

namespace P03

theorem cauchy_schwarz_2d (a b x y : ℝ) :
    (a * x + b * y) ^ 2 ≤ (a ^ 2 + b ^ 2) * (x ^ 2 + y ^ 2) := by
  sorry

end P03
