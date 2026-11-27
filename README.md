# Lean入門:「素数は無限にある」を証明する(前編・後編)

YouTube「海外テックの『これマジ?』」の Lean入門 前編・後編で書いたコードと、演習です。

- 前編:日本語の証明を1行ずつ Lean に写す(偶数 + 偶数 は偶数、整除の和)
  動画:https://youtu.be/T-IzI7fliuA
- 後編:素数は無限にある、を Lean で証明する
  動画:https://youtu.be/aG7pxz4EX1k (2026-11-28 20:00 公開)

## ファイル

| ファイル | 中身 |
|---|---|
| `Part1.lean` | 前編のコード。各行の上に、日本語の証明の対応する1行をコメントで書いています |
| `Part2.lean` | 後編のコード。同じく日本語の証明をコメントで併記 |
| `Exercises/Part1.lean` | 前編の演習(5問)。`sorry` を消して証明を書きます |
| `Exercises/Part2.lean` | 後編の演習(6問、最後の1問は発展) |
| `Solutions/` | 演習の解答 |
| `lean-toolchain`、`lakefile.toml`、`lake-manifest.json` | Lean と Mathlib の版の固定(Lean 4.36.0 / Mathlib v4.36.0) |

## 環境を作る

1. [VS Code](https://code.visualstudio.com/) を入れます。
2. VS Code の拡張機能で「Lean 4」(公式の拡張)を入れます。Lean 本体(elan)の導入は、拡張の案内に従えば済みます。
   手順の正本は https://lean-lang.org/install にあります。
3. このリポジトリを手元に置きます。
   ```bash
   git clone https://github.com/hama-jp/lean-primes-infinite.git
   cd lean-primes-infinite
   ```
4. Mathlib のビルド済みファイルを取ってきます(これをしないと、Mathlib を手元で一からビルドすることになり、とても時間がかかります)。
   ```bash
   lake exe cache get
   ```
5. 全体を検査します。
   ```bash
   lake build
   ```
   `Build completed successfully` と出れば、`Part1.lean`・`Part2.lean`・`Solutions/` の証明がすべてエラーなしで通っています。
6. VS Code でこのフォルダーを開き、`Part1.lean` を開きます。証明の行にカーソルを置くと、右側の Infoview に、その行の時点の仮定とゴールが出ます。

## 演習の進め方

- `Exercises/Part1.lean` を開き、`sorry` を消して証明を書きます。前編の obtain / use / rw / ring だけで解けます。
- `Exercises/Part2.lean` の問1〜3は、`sorry` を `exact?` に書き換えると、Lean が Mathlib から使える定理を探して `Try this:` の行を出します。その行で `exact?` を置き換えれば完成です。
- 埋め終わったかどうかは、次のコマンドで確かめられます。
  ```bash
  lake build Exercises
  ```
  まだ埋めていない問題の数だけ `declaration uses 'sorry'` の警告が出ます。警告が無くなれば全問できています。
- 解答は `Solutions/` にあります。

## 動画で使った Lean の要素

| 要素 | 意味 |
|---|---|
| `theorem 名前 (仮定) : 結論 := by` | 定理の文。`:=` のあとの `by` から証明が始まる |
| `∃ k, …` | 「… となる k がある」 |
| `a ∣ b` | 「a は b を割り切る」。定義は「b = a * c となる c がある」 |
| `obtain ⟨k, hk⟩ := h` | 「… となる k がある」という仮定 h から、k と、k についての式 hk を取り出す |
| `use t` | 「… となるものがある」というゴールに、t を答えとして渡す |
| `rw [h]` | 仮定 h(左辺 = 右辺)を使って、ゴールの左辺を右辺に書き換える |
| `ring` | 式を展開して、両辺が等しいことを確かめる |
| `have h : … := …` | 途中の事実に名前を付けて、仮定に加える |
| `omega` | 自然数・整数の足し算と不等式を自動で確かめる |
| `constructor` | 「A かつ B」のゴールを、A と B の2つのゴールに分ける |
| `by_contra! h` | 背理法。ゴールの否定を仮定 h に加え、矛盾を示すことがゴールになる |
| `exact?` | ゴールを閉じる Mathlib の定理を探す |
| `exact e` | 式 e でゴールを閉じる |
| `lake build` | プロジェクト全体を検査する |

## 記号の打ち方(VS Code の Lean 4 拡張)

Lean のファイルでは、バックスラッシュ `\` に続けて綴りを打つと、記号に置き換わります。たとえば `\exists` と打つと `∃` になります。

- 綴りがほかの綴りの先頭と重なるとき(`\<` は `\<=` の先頭でもある、など)は、すぐには置き換わりません。`Tab` を押すとその場で置き換わります。カーソルを別の場所へ動かしても置き換わります。
- `\<>` と打つと `⟨⟩` が一度に入り、カーソルがかっこの間に来ます。`obtain ⟨k, hk⟩` を書くときに便利です。
- ファイルの中の記号にマウスを重ねると、その記号の打ち方が全部表示されます。

| 記号 | 意味 | 打ち方 |
|---|---|---|
| `∣` | 割り切る(`a ∣ b`) | `\mid`、`\dvd` |
| `∃` | ある(`∃ k, …`) | `\exists`、`\ex` |
| `⟨` `⟩` | 取り出す・渡すときのかっこ | `\<` と `\>`、まとめて `\<>` |
| `ℕ` | 自然数 | `\N`、`\nat` |
| `ℤ` | 整数 | `\Z`、`\int` |
| `≤` | 以下 | `\le`、`\<=` |
| `≠` | 等しくない | `\ne`、`\neq` |
| `∧` | かつ | `\and`、`\wedge` |
| `·` | ゴールが2つ以上あるときの、1つ目・2つ目の印 | `\.`、`\cdot` |

この表の打ち方は、Lean 4 拡張の略記の一覧(vscode-lean4 の `abbreviations.json`、2026-11-27 に確認)から写しました。拡張のメニュー「Documentation…」にある「Docs: Show Unicode Input Abbreviations」で、全部の一覧を見られます。

`|`(キーボードの縦棒)と `∣`(割り切る)は見た目が似ていますが、別の文字です。「割り切る」には上の打ち方で `∣` を入れます。

## 確かめた環境

Lean 4.36.0 / Mathlib v4.36.0 で、`lake build` がエラーも警告もなく通ること、`lake build Exercises` が `sorry` の警告だけで通ることを確かめています。ほかの版では、`exact?` が返す定理の名前が変わることがあります。
