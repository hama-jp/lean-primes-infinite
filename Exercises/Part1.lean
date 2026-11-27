import Mathlib

/-!
# 前編の演習(5問)

`sorry` を消して、証明を書いてください。前編で使った obtain / use / rw / ring だけで解けます。
`lake build Exercises` を実行すると、まだ埋めていない問題の数だけ
「declaration uses `sorry`」の警告が出ます。全部消えたら完成です。解答は `Solutions/Part1.lean`。
-/

namespace Exercises

-- 問1:a と b が奇数なら、a + b は偶数
-- ヒント:n として何をとればよいか、紙で計算してから use に書く
theorem odd_add_odd (a b : ℕ)
    (ha : ∃ k, a = 2 * k + 1)
    (hb : ∃ m, b = 2 * m + 1) :
    ∃ n, a + b = 2 * n := by
  sorry

-- 問2:a が偶数なら、a * b は偶数
theorem even_mul (a b : ℕ)
    (ha : ∃ k, a = 2 * k) :
    ∃ n, a * b = 2 * n := by
  sorry

-- 問3:a が b を割り切るなら、a は b * c も割り切る
theorem dvd_mul_right' (a b c : ℕ)
    (hb : a ∣ b) :
    a ∣ b * c := by
  sorry

-- 問4:整除の推移律。a が b を、b が c を割り切るなら、a は c を割り切る
-- ヒント:rw で代入する順番に気をつける
theorem dvd_trans' (a b c : ℕ)
    (hab : a ∣ b) (hbc : b ∣ c) :
    a ∣ c := by
  sorry

-- 問5:整除の差の補題。整数(ℤ)では引き算も ring で計算できる
theorem dvd_sub' (a b c : ℤ)
    (hb : a ∣ b) (hc : a ∣ c) :
    a ∣ b - c := by
  sorry

end Exercises
