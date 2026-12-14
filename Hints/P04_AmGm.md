# P04 相加平均と相乗平均 のヒント

<details>
<summary>ヒント1（数学）</summary>

両辺とも 0 以上なので、2乗して比べます。
ab ≤ ((a + b) / 2)² を示せばよく、差は (a − b)² / 4 です。

</details>

<details>
<summary>ヒント2（Lean）</summary>

- 根号を外すには `Real.sqrt_le_left` を使います。「0 ≤ y なら、√x ≤ y と x ≤ y² は同値」という定理で、`rw` で書き換えられます
- 0 ≤ (a + b) / 2 という条件が要ります。仮定 `ha`・`hb` から `linarith` で示せます
- 根号が外れたあとは P02・P03 と同じ形です

</details>
