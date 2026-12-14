/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P03 2次元のコーシー・シュワルツの不等式（解答）

## 高校での証明

右辺から左辺を引いて展開すると、
(a² + b²)(x² + y²) − (ax + by)² = a²y² − 2abxy + b²x² = (ay − bx)² ≥ 0
です。
-/

namespace P03

theorem cauchy_schwarz_2d (a b x y : ℝ) :
    (a * x + b * y) ^ 2 ≤ (a ^ 2 + b ^ 2) * (x ^ 2 + y ^ 2) := by
  -- P02 と同じ形です。差が (ay − bx)² になると気づけば、それを渡すだけです。
  nlinarith [sq_nonneg (a * y - b * x)]

end P03
