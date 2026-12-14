# P01 奇数の和 のヒント

<details>
<summary>ヒント1（数学）</summary>

n についての数学的帰納法を使います。
n 項の和から n + 1 項の和に進むとき、増えるのは最後の項 2n + 1 だけです。
n² + (2n + 1) = (n + 1)² を確かめれば済みます。

</details>

<details>
<summary>ヒント2（Lean）</summary>

- `induction n with` で、`zero` と `succ n ih` の2つの場合に分けます
- `Finset.sum_range_succ` は「n + 1 項の和 = n 項の和 + 最後の項」という等式です。`rw` で使います
- 最後に残る多項式の等式は `ring` で閉じます

</details>
