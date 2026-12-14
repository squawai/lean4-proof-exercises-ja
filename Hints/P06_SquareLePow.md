# P06 n² と 2ⁿ のヒント

<details>
<summary>ヒント1（数学）</summary>

n = 4 から始める帰納法です。
n から n + 1 へ進むとき、(n + 1)² ≤ 2n² ≤ 2 · 2ⁿ と2段で比べます。
前半の (n + 1)² ≤ 2n² に、n ≥ 4 を使います。

</details>

<details>
<summary>ヒント2（Lean）</summary>

- 4 から始める帰納法は `induction n, h using Nat.le_induction with` と書き、`base` と `succ n hn ih` の2つの場合に分けます
- `base` は `norm_num` で計算できます
- 2 ^ (n + 1) を 2 * 2 ^ n に直してから `nlinarith` を使います。`rw [pow_succ]` は、思っていないほうの累乗を書き換えることがあります。直したい等式を `have` で作り、それで書き換えると確実です

</details>
