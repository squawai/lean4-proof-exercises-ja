/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P02 3つの変数の不等式（解答）

## 高校での証明

右辺から左辺を引いたものを 2 倍すると、
2(x² + y² + z²) − 2(xy + yz + zx) = (x − y)² + (y − z)² + (z − x)² ≥ 0
です。2 乗は 0 以上なので、差は 0 以上です。
-/

namespace P02

theorem three_squares (x y z : ℝ) : x * y + y * z + z * x ≤ x ^ 2 + y ^ 2 + z ^ 2 := by
  -- `nlinarith` は、仮定と、渡された式を掛け合わせたり足し合わせたりして、
  -- 不等式を導くタクティクです。
  -- ただし「どの 2 乗を使えばよいか」は自分では見つけにくいので、
  -- 高校の証明に出てくる 3 つの 2 乗が 0 以上であること（`sq_nonneg`）を渡します。
  -- ヒントなしの `nlinarith` は、この問題では失敗します（Checks/OneShot.lean）。
  nlinarith [sq_nonneg (x - y), sq_nonneg (y - z), sq_nonneg (z - x)]

end P02
