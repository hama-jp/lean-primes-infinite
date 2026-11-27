import Mathlib

/-!
# 後編の演習の解答

問1〜3の答えは、`exact?` が返した行をそのまま書いたものです(Lean 4.36.0 / Mathlib v4.36.0)。
-/

open Nat

namespace Solutions

-- 問1:n! は 0 より大きい
theorem factorial_pos' (n : ℕ) :
    0 < n ! := by
  exact factorial_pos n

-- 問2:素数は 2 以上
theorem two_le_of_prime (p : ℕ)
    (hp : p.Prime) :
    2 ≤ p := by
  exact Prime.two_le hp

-- 問3:a が b と b + c を割り切るなら、a は c を割り切る
theorem dvd_of_dvd_add (a b c : ℕ)
    (hb : a ∣ b) (hbc : a ∣ b + c) :
    a ∣ c := by
  exact (Nat.dvd_add_iff_right hb).mpr hbc

-- 問4:n! + 1 を割り切る素数がある
theorem exists_prime_dvd (n : ℕ) :
    ∃ p, p.Prime ∧ p ∣ n ! + 1 := by
  have h0 : 0 < n ! := factorial_pos n
  have h1 : n ! + 1 ≠ 1 := by omega
  exact exists_prime_and_dvd h1

-- 問5:どんな n にも、n より大きい素数がある
-- by_contra! で増える仮定が hle : p ≤ n なので、動画の hle の行が要らない
theorem primes_infinite_lt (n : ℕ) :
    ∃ p, n < p ∧ p.Prime := by
  have h0 : 0 < n ! := factorial_pos n
  have h1 : n ! + 1 ≠ 1 := by omega
  obtain ⟨p, hp, hdvd⟩ :=
    exists_prime_and_dvd h1
  use p
  constructor
  · by_contra! hle
    have h2 : p ∣ n ! :=
      (Prime.dvd_factorial hp).mpr hle
    have h3 : p ∣ 1 :=
      (Nat.dvd_add_iff_right h2).mpr hdvd
    exact hp.not_dvd_one h3
  · exact hp

-- 問6(発展):4 で割ると 3 余る素数も、無限にある
-- Mathlib のディリクレの算術級数定理 Nat.forall_exists_prime_gt_and_modEq を使う。
-- (q := 4) (a := 3) を渡し、4 ≠ 0 と「3 と 4 は互いに素」を norm_num で示す
theorem primes_mod_four_eq_three (n : ℕ) :
    ∃ p, n < p ∧ p.Prime ∧ p % 4 = 3 := by
  obtain ⟨p, hpn, hp, hmod⟩ :=
    Nat.forall_exists_prime_gt_and_modEq n (q := 4) (a := 3) (by norm_num) (by norm_num)
  exact ⟨p, hpn, hp, hmod⟩

end Solutions
