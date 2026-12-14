# 数学に不慣れなエンジニアのための Lean 4 証明演習問題集

論計舎の教材です。
高校数学の範囲の7問を、Lean 4 と Mathlib で証明します。

## この問題集について

- 題材は、高校で習う「確かに成り立つ」事実です。公式を覚えているかではなく、高校数学の知識から導くものを選びました。
- 高校の教科書なら、どれも1〜3行で証明できます。重いのは数学ではなく、「その一手を Lean でどう書くか」のほうです。
- どの問題も、Mathlib の検索（`exact?`）や自動化のタクティク（`simp`・`nlinarith`・`grind` など）を1行打つだけでは解けません。このことは機械で確かめてあります（[`Checks/OneShot.lean`](Checks/OneShot.lean)）。

## 想定している読者

前提にしていること:

- ふだんプログラムを書いていること
- ターミナルと VS Code を使えること
- 高校数学（数列の和、平方完成、整数の余り）を、忘れていても見れば思い出せること

前提にしていないこと:

- Lean を使ったことがあること
- 証明を書いた経験があること

## 問題

| 番号 | 示すこと | 使う道具 |
|---|---|---|
| P01 | 1 + 3 + … + (2n − 1) = n² | 帰納法 |
| P02 | xy + yz + zx ≤ x² + y² + z² | `nlinarith` にヒントを渡す |
| P03 | (ax + by)² ≤ (a² + b²)(x² + y²) | 同上 |
| P04 | a, b ≥ 0 なら √(ab) ≤ (a + b)/2 | 同上と、根号を外す定理 |
| P05 | n³ − n は 6 で割り切れる | 余りで場合分け |
| P06 | n ≥ 4 なら n² ≤ 2ⁿ | 4 から始める帰納法 |
| P07 | 1/(1·2) + … + 1/(n(n+1)) = n/(n+1) | 帰納法と、自然数から実数への変換 |

P01 から順に解くのがおすすめです。
P02〜P04 は、同じ型の問題を続けて解くことで型が身につくように並べています。
P07 は、数学よりも Lean 特有の作業でつまずきやすい問題なので、最後に置きました。

## ファイルの構成

```
Exercises/   問題。証明の部分が sorry になっています
Hints/       ヒント。数学のヒントと Lean のヒントの2段で、開くまで中身は見えません
Solutions/   解答。使ったタクティクを、初めて出てきたところで説明しています
Checks/      1行の手では解けないことの検査
```

## 環境を整える

1. VS Code に拡張機能「Lean 4」を入れます。拡張機能の案内に従うと、Lean の版を管理する elan も入ります。手順の詳細は公式の [Install Lean](https://lean-lang.org/install/) にあります。
2. このリポジトリを手元に置き、Mathlib のビルド済みファイルを取得します。数 GB あり、回線によっては時間がかかります。

   ```sh
   git clone https://github.com/squawai/lean4-proof-exercises-ja.git
   cd lean4-proof-exercises-ja
   lake exe cache get
   ```

3. VS Code でこのフォルダを開き、`Exercises/P01_OddSum.lean` を開きます。右側に Lean Infoview が出て、`sorry` の行にカーソルを置くと示すべきこと（ゴール）が表示されれば、準備は完了です。最初に開くときは、読み込みに数十秒かかります。

Lean と Mathlib の版は v4.36.0 です。`lean-toolchain` に書いてあるので、elan が自動で合わせます。

## 解き方

1. `Exercises/` のファイルの `sorry` を消し、証明を書きます。カーソルを動かすと、その時点のゴールが Infoview に出ます。
2. 詰まったら `Hints/` の同じ名前のファイルを開きます。まずヒント1（数学）を、それでも進まなければヒント2（Lean）を開いてください。
3. 解けたら、あるいはどうしても進まなければ、`Solutions/` と比べます。解答と違う証明でも、エラーが出なければ正しい証明です。

## Lean の文法を知りたいとき

この問題集では、Lean の文法を一から説明していません。必要に応じて次を参照してください。

- [Lean by Example](https://lean-ja.github.io/)（日本語の入門資料の入口）
- [Theorem Proving in Lean 4 日本語訳](https://aconite-ac.github.io/theorem_proving_in_lean4_ja/)
- [Mathematics in Lean](https://leanprover-community.github.io/mathematics_in_lean/)（英語。Mathlib を使った証明の書き方）

## 検査

`lake build` で、解答がすべて通ることと、1行の手では解けないことを確かめます。
GitHub Actions でも、push のたびに同じ検査が走ります。

問題と検査のファイルでは「declaration uses 'sorry'」という警告が出ますが、想定どおりです。
`Checks/` では、各問に1行の手を当てたあとに残るゴールを `sorry` で閉じています。

P07 の `exact?` だけは検査に入れていません。v4.36.0 では探索が上限内に終わらず、エラーになるためです。詳しくは `Checks/OneShot.lean` のコメントにあります。

## ライセンス

- `.lean` ファイル（コメントを含む）と設定ファイル: [Apache License 2.0](LICENSE)。Mathlib と同じライセンスです。配るときは、[`NOTICE`](NOTICE) の表示も含めてください。
- `README.md` と `Hints/` の文章: [クリエイティブ・コモンズ 表示 4.0 国際（CC BY 4.0）](LICENSE-docs.md)。使うときは、出典として「川井 新（論計舎）」とこのリポジトリを示してください。

## 作者について

川井 新（論計舎）。数理論理学・理論計算機科学のオンライン家庭教師をしています。
詳細は次のサイトをご覧ください: https://ronkeisha.com/
YouTube: https://www.youtube.com/@ronkeisha
