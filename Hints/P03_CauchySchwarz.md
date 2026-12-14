# P03 2次元のコーシー・シュワルツの不等式 のヒント

<details>
<summary>ヒント1（数学）</summary>

右辺から左辺を引いて展開すると、ある1つの式の2乗になります。
a²y² と b²x² が残ることに注目してください。

</details>

<details>
<summary>ヒント2（Lean）</summary>

P02 と同じく、`nlinarith` に `sq_nonneg (…)` を1つ渡します。
括弧の中は、ヒント1で2乗になった式です。

</details>
