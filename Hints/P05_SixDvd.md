# P05 6 の倍数 のヒント

<details>
<summary>ヒント1（数学）</summary>

n を 6 で割った余りで、6 つの場合に分けます。
それぞれの場合に n³ − n を 6 で割った余りを計算すると、どれも 0 になります。

</details>

<details>
<summary>ヒント2（Lean）</summary>

- `Int.dvd_iff_emod_eq_zero` で「6 ∣ m」を「m % 6 = 0」に書き換えます
- 「n % 6 は 0 から 5 のどれか」は `omega` で示せます。`have` で仮定として置き、`rcases` で6つの場合に分けます
- 各場合は `simp` に、余りの計算規則 `Int.sub_emod`・`Int.mul_emod` と `pow_succ`、その場合の仮定を渡すと閉じます

</details>
