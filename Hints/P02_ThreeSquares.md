# P02 3つの変数の不等式 のヒント

<details>
<summary>ヒント1（数学）</summary>

右辺から左辺を引いたものを2倍して、2乗の和の形に直します。
(x − y)² + (y − z)² + (z − x)² を展開してみてください。

</details>

<details>
<summary>ヒント2（Lean）</summary>

- `sq_nonneg t` は「t² ≥ 0」という事実です
- `nlinarith [事実1, 事実2, …]` のように、使ってほしい事実を角括弧で渡せます
- ヒント1の3つの2乗を渡せば閉じます

</details>
