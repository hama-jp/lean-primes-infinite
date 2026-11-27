import Mathlib

/-!
# Lean入門 前編:日本語の証明を1行ずつ Lean に写す

動画で書いたコードそのままです。各行の上のコメントが、日本語の証明の対応する1行です。
-/

-- 定理:a と b が偶数なら、a + b も偶数
theorem even_add_even (a b : ℕ)
    (ha : ∃ k, a = 2 * k)
    (hb : ∃ m, b = 2 * m) :
    ∃ n, a + b = 2 * n := by
  -- a は偶数なので、a = 2k と書ける
  obtain ⟨k, hk⟩ := ha
  -- b も偶数なので、b = 2m と書ける
  obtain ⟨m, hm⟩ := hb
  -- n として k + m をとる
  use k + m
  -- a と b に 2k と 2m を代入する
  rw [hk, hm]
  -- 展開すれば、2k + 2m = 2(k + m) で等しい
  ring

-- a ∣ b(a は b を割り切る)は、「b = a * c となる c がある」の略記

-- 定理:a が b と c を割り切るなら、a は b + c も割り切る
-- 証明の5行は、上の偶数の定理と同じ
theorem dvd_add' (a b c : ℕ)
    (hb : a ∣ b) (hc : a ∣ c) :
    a ∣ b + c := by
  -- a は b を割り切るので、b = ak と書ける
  obtain ⟨k, hk⟩ := hb
  -- a は c を割り切るので、c = am と書ける
  obtain ⟨m, hm⟩ := hc
  -- 商として k + m をとる
  use k + m
  -- b と c に ak と am を代入する
  rw [hk, hm]
  -- 展開すれば、ak + am = a(k + m) で等しい
  ring
