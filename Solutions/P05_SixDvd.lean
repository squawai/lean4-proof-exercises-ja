/-
Copyright (c) 2026 川井 新（論計舎）. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: 川井 新
-/
import Mathlib

/-!
# P05 6 の倍数（解答）

## 高校での証明

n を 6 で割った余りで場合を分けます。余りが 0, 1, …, 5 のそれぞれについて、
n³ − n を 6 で割った余りを計算すると、どれも 0 になります。

（n³ − n = (n − 1)n(n + 1) が連続する 3 つの整数の積だから、という証明もあります。
Lean では、余りで場合を分けるほうが素直に書けます。）
-/

namespace P05

theorem six_dvd (n : ℤ) : 6 ∣ n ^ 3 - n := by
  -- 「6 で割り切れる」を「6 で割った余りが 0」に書き換えます。
  rw [Int.dvd_iff_emod_eq_zero]
  -- n を 6 で割った余りは 0 から 5 のどれかです。
  -- `omega` は、整数と自然数の一次の式（足し算・定数倍・余り）についての命題を閉じます。
  have h : n % 6 = 0 ∨ n % 6 = 1 ∨ n % 6 = 2 ∨ n % 6 = 3 ∨ n % 6 = 4 ∨ n % 6 = 5 := by
    omega
  -- `rcases` で 6 つの場合に分け、`<;>` で、どの場合にも同じ手を使います。
  -- `simp` に、余りの計算規則（引き算・掛け算の余りは、余りどうしで計算してよい）と
  -- その場合の余り `h` を渡すと、n の代わりに余りで計算して 0 になることを確かめます。
  -- `pow_succ` は、3 乗を掛け算に直すために渡しています。
  rcases h with h | h | h | h | h | h <;> simp [pow_succ, Int.sub_emod, Int.mul_emod, h]

end P05
