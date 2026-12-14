/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P02 3つの変数の不等式

実数 x, y, z について、xy + yz + zx ≤ x² + y² + z² を示してください。

ヒント: `Hints/P02_ThreeSquares.md`
-/

namespace P02

theorem three_squares (x y z : ℝ) : x * y + y * z + z * x ≤ x ^ 2 + y ^ 2 + z ^ 2 := by
  sorry

end P02
