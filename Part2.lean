import Mathlib

/-!
# Lean入門 後編:素数は無限にある、を Lean で証明する

動画で書いたコードそのままです。各行の上のコメントが、日本語の証明の対応する1行です。
「素数は無限にある」を、「どんな n にも、n 以上の素数がある」と言い換えて証明します。
-/

open Nat

-- 定理:どんな自然数 n にも、n 以上の素数 p がある
theorem primes_infinite (n : ℕ) :
    ∃ p, n ≤ p ∧ p.Prime := by
  -- n! は 0 より大きい
  have h0 : 0 < n ! := factorial_pos n
  -- だから n! + 1 は 1 ではない
  have h1 : n ! + 1 ≠ 1 := by omega
  -- 1 でない数は素数で割り切れる。n! + 1 を割る素数を p とする
  obtain ⟨p, hp, hdvd⟩ :=
    exists_prime_and_dvd h1
  -- この p が答え
  use p
  -- 示すことは2つ:p は n 以上、p は素数
  constructor
  -- p が n より小さいと仮定する(背理法)
  · by_contra! hlt
    -- すると p ≤ n
    have hle : p ≤ n := by omega
    -- p ≤ n の素数なので、p は n! を割る
    have h2 : p ∣ n ! :=
      (Prime.dvd_factorial hp).mpr hle
    -- p は n! と n! + 1 を割るので、1 を割る
    have h3 : p ∣ 1 :=
      (Nat.dvd_add_iff_right h2).mpr hdvd
    -- 素数は 1 を割らないので、矛盾
    exact hp.not_dvd_one h3
  -- p は素数(p のとり方から)
  · exact hp
