import Mathlib

/-!
# 前編の演習の解答
-/

namespace Solutions

-- 問1:a と b が奇数なら、a + b は偶数
-- (2k + 1) + (2m + 1) = 2(k + m + 1)
theorem odd_add_odd (a b : ℕ)
    (ha : ∃ k, a = 2 * k + 1)
    (hb : ∃ m, b = 2 * m + 1) :
    ∃ n, a + b = 2 * n := by
  obtain ⟨k, hk⟩ := ha
  obtain ⟨m, hm⟩ := hb
  use k + m + 1
  rw [hk, hm]
  ring

-- 問2:a が偶数なら、a * b は偶数
-- 2k × b = 2(k × b)
theorem even_mul (a b : ℕ)
    (ha : ∃ k, a = 2 * k) :
    ∃ n, a * b = 2 * n := by
  obtain ⟨k, hk⟩ := ha
  use k * b
  rw [hk]
  ring

-- 問3:a が b を割り切るなら、a は b * c も割り切る
-- b = ak なので、bc = a(kc)
theorem dvd_mul_right' (a b c : ℕ)
    (hb : a ∣ b) :
    a ∣ b * c := by
  obtain ⟨k, hk⟩ := hb
  use k * c
  rw [hk]
  ring

-- 問4:整除の推移律
-- b = ak、c = bm なので、c = (ak)m = a(km)。先に c を b で書き、次に b を a で書く
theorem dvd_trans' (a b c : ℕ)
    (hab : a ∣ b) (hbc : b ∣ c) :
    a ∣ c := by
  obtain ⟨k, hk⟩ := hab
  obtain ⟨m, hm⟩ := hbc
  use k * m
  rw [hm, hk]
  ring

-- 問5:整除の差の補題(整数)
-- b = ak、c = am なので、b - c = a(k - m)
theorem dvd_sub' (a b c : ℤ)
    (hb : a ∣ b) (hc : a ∣ c) :
    a ∣ b - c := by
  obtain ⟨k, hk⟩ := hb
  obtain ⟨m, hm⟩ := hc
  use k - m
  rw [hk, hm]
  ring

end Solutions
