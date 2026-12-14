# P07 部分分数で消える和 のヒント

<details>
<summary>ヒント1（数学）</summary>

部分分数に分けて消す方法のほかに、帰納法でも示せます。
n + 1 のときは、n/(n + 1) + 1/((n + 1)(n + 2)) = (n + 1)/(n + 2) を確かめれば十分です。

</details>

<details>
<summary>ヒント2（Lean）</summary>

- 流れは P01 と同じで、`induction`、`Finset.sum_range_succ`、帰納法の仮定の順に書き換えます
- 書き換えたあと、ゴールに「自然数を実数に変換したもの」が現れます。`push_cast` で変換を内側に押し込みます
- 分母は `field_simp` で払い、残った等式を `ring` で閉じます

</details>
