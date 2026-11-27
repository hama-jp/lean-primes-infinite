import Mathlib

/-!
# 後編の演習(6問)

`sorry` を消して、証明を書いてください。問1〜3は `exact?` で Mathlib の定理を探すと解けます。
`exact?` が見つけた行(Try this: のあと)を、そのまま `exact?` と置き換えれば完成です。
`lake build Exercises` を実行すると、まだ埋めていない問題の数だけ
「declaration uses `sorry`」の警告が出ます。解答は `Solutions/Part2.lean`。
-/

open Nat

namespace Exercises

-- 問1:n! は 0 より大きい
theorem factorial_pos' (n : ℕ) :
    0 < n ! := by
  sorry

-- 問2:素数は 2 以上
theorem two_le_of_prime (p : ℕ)
    (hp : p.Prime) :
    2 ≤ p := by
  sorry

-- 問3:a が b と b + c を割り切るなら、a は c を割り切る
theorem dvd_of_dvd_add (a b c : ℕ)
    (hb : a ∣ b) (hbc : a ∣ b + c) :
    a ∣ c := by
  sorry

-- 問4:n! + 1 を割り切る素数がある
-- ヒント:動画の h0・h1 と exists_prime_and_dvd
theorem exists_prime_dvd (n : ℕ) :
    ∃ p, p.Prime ∧ p ∣ n ! + 1 := by
  sorry

-- 問5:どんな n にも、n より大きい素数がある(n ≤ p ではなく n < p)
-- ヒント:by_contra! で増える仮定が p < n ではなく p ≤ n になる。動画の証明より1行短くなる
theorem primes_infinite_lt (n : ℕ) :
    ∃ p, n < p ∧ p.Prime := by
  sorry

-- 問6(発展):4 で割ると 3 余る素数も、無限にある
-- 手で書く証明は長くなります(4 × n! − 1 を割る素数を考える方法が知られています)。
-- 解答では Mathlib にある「ディリクレの算術級数定理」を使っています。
theorem primes_mod_four_eq_three (n : ℕ) :
    ∃ p, n < p ∧ p.Prime ∧ p % 4 = 3 := by
  sorry

end Exercises
