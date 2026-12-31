/-
  ProofMesh L-oeis-a005809 branch: n = 2^a (a ≥ 1).

  Main result:
    `not_dvd_choose_sub_three_of_pow_two`:
      for every a ≥ 1,  (2^a)^3 ∤ Nat.choose (3 * 2^a) (2^a) - 3.

  Strategy (elementary, no p-adic analysis beyond Kummer's valuation formula):
    1. Kummer: for 1 ≤ k < 2^a,
         v_2(C(2^a,k))   = a   - v_2(k),
         v_2(C(2^(a+1),k)) = a+1 - v_2(k).
    2. Vandermonde:  C(3m,m) = Σ_{i=0}^{m} C(2m,i) C(m,i).
       For 1 ≤ i ≤ m-1, v_2(C(2m,i) C(m,i)) = 2a+1-2v_2(i) ≥ 3, so
       C(3m,m) ≡ 1 + C(2m,m)  (mod 8),  m = 2^a.
    3. Squared-row identity: C(2m,m) = Σ_{i=0}^{m} C(m,i)^2.
       For 1 ≤ i ≤ m-1 and i ≠ 2^(a-1): v_2(C(m,i)) ≥ 2, so C(m,i)^2 ≡ 0 (mod 8);
       for i = 2^(a-1): v_2(C(m,i)) = 1, so C(m,i) = 2y with y odd, and
       C(m,i)^2 = 4 y^2 ≡ 4 (mod 8).
       Hence C(2m,m) ≡ 1 + 1 + 4 ≡ 6 (mod 8).
    4. Therefore C(3*2^a, 2^a) ≡ 1 + 6 = 7 (mod 8), so C(3*2^a,2^a) - 3 ≡ 4 (mod 8),
       which is not divisible by 8; since 3 ≤ 3a for a ≥ 1, 8 ∣ (2^a)^3, hence
       (2^a)^3 cannot divide C(3*2^a,2^a) - 3.
-/
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic

open Nat Finset

namespace LeanPP

/-! ### 1. Basic 2-adic valuation helpers for binomial coefficients -/

/-- Kummer at a power of two: for `0 < k < 2^a`, `v_2(C(2^a,k)) = a - v_2(k)`. -/
lemma factorization_two_choose_two_pow {a k : ℕ} (hk0 : k ≠ 0) (hkm : k < 2 ^ a) :
    (Nat.choose (2 ^ a) k).factorization 2 = a - k.factorization 2 :=
  Nat.factorization_choose_prime_pow (p := 2) (n := a) (k := k) (by norm_num) (le_of_lt hkm) hk0

/-- For `0 < k < 2^a`, we have `v_2(k) ≤ a - 1`. -/
lemma factorization_two_le_of_lt_two_pow {a k : ℕ} (hk0 : k ≠ 0) (hkm : k < 2 ^ a) :
    k.factorization 2 ≤ a - 1 := by
  have hdvd : 2 ^ k.factorization 2 ∣ k :=
    (Nat.Prime.pow_dvd_iff_le_factorization (p := 2) (k := k.factorization 2) (n := k)
      (by norm_num) hk0).mpr le_rfl
  have hle : 2 ^ k.factorization 2 ≤ k := Nat.le_of_dvd (Nat.pos_of_ne_zero hk0) hdvd
  have hlt : 2 ^ k.factorization 2 < 2 ^ a := lt_of_le_of_lt hle hkm
  have hlt' : k.factorization 2 < a := by
    by_contra h
    have hle' : 2 ^ a ≤ 2 ^ k.factorization 2 := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  omega

/-- The mixed Vandermonde term is divisible by 8:
for `1 ≤ k < 2^a`, `8 ∣ C(2^(a+1),k) * C(2^a,k)`. -/
lemma eight_dvd_choose_mul_choose {a k : ℕ} (hk1 : 1 ≤ k) (hkm : k < 2 ^ a) :
    8 ∣ Nat.choose (2 * 2 ^ a) k * Nat.choose (2 ^ a) k := by
  have hk0 : k ≠ 0 := by omega
  have hpow : 2 * 2 ^ a = 2 ^ (a + 1) := by rw [Nat.pow_succ]; ring
  rw [hpow]
  have hlt1 : k < 2 ^ (a + 1) := by
    have hlt' : 2 ^ a < 2 ^ (a + 1) := Nat.pow_lt_pow_succ (by norm_num : 1 < 2)
    omega
  have hle : k.factorization 2 ≤ a - 1 := factorization_two_le_of_lt_two_pow hk0 hkm
  have hC1 : (Nat.choose (2 ^ a) k).factorization 2 = a - k.factorization 2 :=
    factorization_two_choose_two_pow hk0 hkm
  have hC2 : (Nat.choose (2 ^ (a + 1)) k).factorization 2 = (a + 1) - k.factorization 2 :=
    factorization_two_choose_two_pow (a := a + 1) (k := k) hk0 hlt1
  have hne1 : Nat.choose (2 ^ a) k ≠ 0 := Nat.choose_ne_zero_iff.mpr (le_of_lt hkm)
  have hne2 : Nat.choose (2 ^ (a + 1)) k ≠ 0 := Nat.choose_ne_zero_iff.mpr (le_of_lt hlt1)
  have hprodne : Nat.choose (2 ^ (a + 1)) k * Nat.choose (2 ^ a) k ≠ 0 := mul_ne_zero hne2 hne1
  have hfac : (Nat.choose (2 ^ (a + 1)) k * Nat.choose (2 ^ a) k).factorization 2
      = 2 * a + 1 - 2 * k.factorization 2 := by
    rw [Nat.factorization_mul hne2 hne1]
    simp only [Finsupp.add_apply, hC2, hC1]
    omega
  have h3 : 3 ≤ (Nat.choose (2 ^ (a + 1)) k * Nat.choose (2 ^ a) k).factorization 2 := by
    have ha1 : 1 ≤ a := by
      by_contra h
      have ha0 : a = 0 := by omega
      rw [ha0] at hkm
      simp at hkm
      omega
    have hle' : k.factorization 2 + 1 ≤ a := by omega
    have hsub : 1 ≤ a - k.factorization 2 := by omega
    have heq : 2 * a + 1 - 2 * k.factorization 2 = 2 * (a - k.factorization 2) + 1 := by omega
    rw [hfac, heq]
    omega
  have hpow3 := (Nat.Prime.pow_dvd_iff_le_factorization (p := 2) (k := 3)
    (n := Nat.choose (2 ^ (a + 1)) k * Nat.choose (2 ^ a) k) (by norm_num) hprodne).mpr h3
  simpa using hpow3

/-- `v_2(C(2^a, 2^(a-1))) = 1` for `a ≥ 1`. -/
lemma factorization_two_choose_half {a : ℕ} (ha : 1 ≤ a) :
    (Nat.choose (2 ^ a) (2 ^ (a - 1))).factorization 2 = 1 := by
  have hk0 : 2 ^ (a - 1) ≠ 0 := by positivity
  have hlt : 2 ^ (a - 1) < 2 ^ a :=
    Nat.pow_lt_pow_right (by norm_num) (by omega)
  rw [factorization_two_choose_two_pow hk0 hlt,
    Nat.factorization_pow_self (p := 2) (n := a - 1) (by norm_num)]
  omega

/-- If `y` is odd then `y^2 ≡ 1 (mod 8)`. -/
lemma sq_eq_one_mod_eight_of_odd {y : ℕ} (hy : y % 2 = 1) : y ^ 2 % 8 = 1 := by
  have hodd : Odd y := (odd_iff).mpr hy
  obtain ⟨t, rfl⟩ := hodd.exists_bit1
  obtain ⟨s, hs⟩ := Nat.even_mul_succ_self t
  have hs' : t * (t + 1) = 2 * s := by omega
  have hsq : (2 * t + 1) ^ 2 = 4 * (t * (t + 1)) + 1 := by ring
  rw [hsq, hs']
  omega

/-! ### 2. Two explicit sum evaluations in `ZMod 8` -/

/-- If `x` has 2-adic valuation exactly 1 then `x^2 ≡ 4 (mod 8)`. -/
lemma sq_eq_four_of_factorization_two_one {x : ℕ} (hx : x.factorization 2 = 1) :
    (x : ZMod 8) ^ 2 = 4 := by
  have hx0 : x ≠ 0 := by
    intro h; rw [h] at hx; simp at hx
  have h2dvd : 2 ^ 1 ∣ x :=
    (Nat.Prime.pow_dvd_iff_le_factorization (p := 2) (k := 1) (n := x)
      (by norm_num) hx0).mpr (by omega)
  obtain ⟨y, hy⟩ := h2dvd
  have hy0 : y ≠ 0 := by
    intro h; rw [h, mul_zero] at hy; exact hx0 hy
  -- `y` is odd
  have hyfac : y.factorization 2 = 0 := by
    have h1 : x.factorization 2 = 1 := hx
    have hy' : x = 2 * y := by simpa using hy
    rw [hy'] at h1
    have hmul := Nat.factorization_mul (a := 2) (b := y) (by norm_num) hy0
    rw [hmul] at h1
    have h2 : (2 : ℕ).factorization 2 = 1 := by
      simpa using Nat.factorization_pow_self (p := 2) (n := 1) (by norm_num)
    simp only [Finsupp.add_apply, h2] at h1
    omega
  have hyodd : y % 2 = 1 := by
    by_contra h
    have h0 : y % 2 = 0 := by omega
    have h2dvd : 2 ∣ y := Nat.dvd_of_mod_eq_zero h0
    have hle : 1 ≤ y.factorization 2 :=
      (Nat.Prime.pow_dvd_iff_le_factorization (p := 2) (k := 1) (n := y)
        (by norm_num) hy0).mp (by simpa using h2dvd)
    omega
  have hy2 : y ^ 2 % 8 = 1 := sq_eq_one_mod_eight_of_odd hyodd
  have hy2z : (y : ZMod 8) ^ 2 = 1 := by
    rw [← Nat.cast_pow]
    have hdecomp : y ^ 2 = 8 * (y ^ 2 / 8) + 1 := by
      have := Nat.div_add_mod (y ^ 2) 8
      omega
    rw [hdecomp, Nat.cast_add, Nat.cast_one]
    have h8 : ((8 * (y ^ 2 / 8) : ℕ) : ZMod 8) = 0 :=
      (ZMod.natCast_eq_zero_iff _ _).mpr (dvd_mul_right 8 _)
    rw [h8, zero_add]
  -- now x = 2*y, so x^2 = 4*y^2 = 4 in ZMod 8
  rw [hy]
  push_cast
  rw [mul_pow, hy2z]
  norm_num

/-- Auxiliary step: `C(3m,m) ≡ 1 + C(2m,m) (mod 8)` for `m = 2^a`, `a ≥ 1`. -/
lemma choose_three_mul_mod_eight {a : ℕ} (ha : 1 ≤ a) :
    (Nat.choose (3 * 2 ^ a) (2 ^ a) : ZMod 8)
      = 1 + (Nat.choose (2 * 2 ^ a) (2 ^ a) : ZMod 8) := by
  set m := 2 ^ a with hm
  have hm1 : 1 ≤ m := by
    rw [hm]
    have h := pow_pos (by norm_num : (0 : ℕ) < 2) a
    omega
  -- Vandermonde identity
  have hvm := Nat.add_choose_eq (2 * m) m m
  have h3 : 2 * m + m = 3 * m := by ring
  rw [← h3, hvm]
  push_cast
  rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ
    (fun i j => (Nat.choose (2 * m) i : ZMod 8) * (Nat.choose m j : ZMod 8)) m]
  -- abbreviations for the summand
  let g : ℕ → ZMod 8 := fun i => (Nat.choose (2 * m) i : ZMod 8) * (Nat.choose m (m - i) : ZMod 8)
  change (∑ i ∈ Finset.range (m + 1), g i) = 1 + (Nat.choose (2 * m) m : ZMod 8)
  -- peel off i = 0 and i = m
  have h0mem : (0 : ℕ) ∈ Finset.range (m + 1) := by simp
  have hmmem : m ∈ (Finset.range (m + 1)).erase 0 := by
    rw [Finset.mem_erase, Finset.mem_range]; omega
  have hA : g 0 + ∑ x ∈ (Finset.range (m + 1)).erase 0, g x
      = ∑ x ∈ Finset.range (m + 1), g x := Finset.add_sum_erase _ _ h0mem
  have hB : g m + ∑ x ∈ ((Finset.range (m + 1)).erase 0).erase m, g x
      = ∑ x ∈ (Finset.range (m + 1)).erase 0, g x := Finset.add_sum_erase _ _ hmmem
  have hrest : ∑ x ∈ ((Finset.range (m + 1)).erase 0).erase m, g x = 0 := by
    apply Finset.sum_eq_zero
    intro x hx
    rw [Finset.mem_erase, Finset.mem_erase, Finset.mem_range] at hx
    obtain ⟨hxm, hx0, hxlt⟩ := hx
    have hx1 : 1 ≤ x := by omega
    have hxlt' : x < m := by omega
    -- 8 ∣ C(2m,x) * C(m,x)
    have h8 : 8 ∣ Nat.choose (2 * m) x * Nat.choose m x := by
      have hxlt2 : x < 2 ^ a := by rw [← hm]; exact hxlt'
      rw [hm]
      exact eight_dvd_choose_mul_choose hx1 hxlt2
    simp only [g]
    rw [← Nat.cast_mul, Nat.choose_symm (le_of_lt hxlt')]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr h8
  have hg0 : g 0 = 1 := by
    simp [g]
  have hgm : g m = (Nat.choose (2 * m) m : ZMod 8) := by
    simp [g]
  rw [← hA, hg0, ← hB, hgm, hrest, add_zero]

/-- Auxiliary step: `C(2m,m) ≡ 6 (mod 8)` for `m = 2^a`, `a ≥ 1`. -/
lemma central_choose_mod_eight {a : ℕ} (ha : 1 ≤ a) :
    (Nat.choose (2 * 2 ^ a) (2 ^ a) : ZMod 8) = 6 := by
  have hsq := Nat.sum_range_choose_sq (2 ^ a)
  rw [← hsq]
  push_cast
  set m := 2 ^ a with hm
  let k0 := 2 ^ (a - 1)
  -- basic facts about k0
  have hk0pos : 0 < k0 := by positivity
  have hk0lt : k0 < m := by
    rw [hm]
    exact Nat.pow_lt_pow_right (by norm_num) (by omega)
  have hmk : 2 * k0 = m := by
    rw [hm]
    have h' : a = (a - 1) + 1 := by omega
    rw [h', Nat.pow_succ]
    ring
  let g : ℕ → ZMod 8 := fun i => ((Nat.choose m i : ZMod 8)) ^ 2
  change (∑ i ∈ Finset.range (m + 1), g i) = 6
  -- peel off i = 0, i = m, i = k0
  have h0mem : (0 : ℕ) ∈ Finset.range (m + 1) := by simp
  have hmmem : m ∈ (Finset.range (m + 1)).erase 0 := by
    rw [Finset.mem_erase]; simp; omega
  have hk0mem : k0 ∈ ((Finset.range (m + 1)).erase 0).erase m := by
    rw [Finset.mem_erase, Finset.mem_erase]
    refine ⟨by omega, by omega, ?_⟩
    simp only [Finset.mem_range]
    omega
  have hA : g 0 + ∑ x ∈ (Finset.range (m + 1)).erase 0, g x
      = ∑ x ∈ Finset.range (m + 1), g x := Finset.add_sum_erase _ _ h0mem
  have hB : g m + ∑ x ∈ ((Finset.range (m + 1)).erase 0).erase m, g x
      = ∑ x ∈ (Finset.range (m + 1)).erase 0, g x := Finset.add_sum_erase _ _ hmmem
  have hC : g k0 + ∑ x ∈ (((Finset.range (m + 1)).erase 0).erase m).erase k0, g x
      = ∑ x ∈ ((Finset.range (m + 1)).erase 0).erase m, g x := Finset.add_sum_erase _ _ hk0mem
  -- terms other than 0, m, k0 are 0
  have hrest : ∑ x ∈ (((Finset.range (m + 1)).erase 0).erase m).erase k0, g x = 0 := by
    apply Finset.sum_eq_zero
    intro x hx
    rw [Finset.mem_erase, Finset.mem_erase, Finset.mem_erase, Finset.mem_range] at hx
    obtain ⟨hxk, hxm, hx0, hxlt⟩ := hx
    have hx1 : 1 ≤ x := by omega
    have hxlt' : x < 2 ^ a := by
      rw [hm] at hxlt; omega
    -- factorization of C(m,x)
    have hfac : (Nat.choose (2 ^ a) x).factorization 2 = a - x.factorization 2 :=
      factorization_two_choose_two_pow (by omega) hxlt'
    -- show x.factorization 2 ≤ a - 2
    have hle : x.factorization 2 ≤ a - 2 := by
      by_contra hcon
      have hge : a - 1 ≤ x.factorization 2 := by omega
      have hdvd : 2 ^ (a - 1) ∣ x :=
        (Nat.Prime.pow_dvd_iff_le_factorization (p := 2) (k := a - 1) (n := x)
          (by norm_num) (by omega)).mpr hge
      obtain ⟨q, hq⟩ := hdvd
      have hxeq : x = k0 * q := by rw [hq]
      have hq1 : 1 ≤ q := by
        by_contra hq0
        have hq' : q = 0 := by omega
        rw [hxeq, hq'] at hx0
        simp at hx0
      have hq2 : q < 2 := by
        have hlt2 : k0 * q < k0 * 2 := by
          have h' : k0 * q < 2 * k0 := by omega
          rwa [mul_comm 2 k0] at h'
        exact (Nat.mul_lt_mul_left hk0pos).mp hlt2
      have hqeq : q = 1 := by omega
      apply hxk
      rw [hxeq, hqeq, mul_one]
    have hfac_ge : 2 ≤ (Nat.choose m x).factorization 2 := by
      have ha2 : 2 ≤ a := by
        by_contra hcon
        have ha1 : a = 1 := by omega
        have hk0one : k0 = 1 := by
          unfold k0
          rw [show a - 1 = 0 by omega]
          rfl
        have hm2 : m = 2 := by rw [hm, ha1]; norm_num
        apply hxk
        rw [hk0one]
        omega
      have : m = 2 ^ a := hm.symm
      rw [this, hfac]
      omega
    -- hence 4 ∣ C(m,x), so 8 ∣ C(m,x)^2
    have h4 : 4 ∣ Nat.choose m x := by
      have h4' : 2 ^ 2 ∣ Nat.choose m x :=
        (Nat.Prime.pow_dvd_iff_le_factorization (p := 2) (k := 2) (n := Nat.choose m x)
          (by norm_num) (Nat.choose_ne_zero_iff.mpr (le_of_lt (by omega : x < m)))).mpr hfac_ge
      simpa using h4'
    have h8sq : 8 ∣ Nat.choose m x ^ 2 := by
      obtain ⟨t, ht⟩ := h4
      refine ⟨2 * t ^ 2, ?_⟩
      rw [ht]
      ring
    simp only [g]
    rw [← Nat.cast_pow]
    exact (ZMod.natCast_eq_zero_iff _ _).mpr h8sq
  -- values at the three special points
  have hg0 : g 0 = 1 := by simp [g]
  have hgm : g m = 1 := by simp [g]
  have hgk0 : g k0 = 4 := by
    have hfac1 : (Nat.choose m k0).factorization 2 = 1 := by
      have : m = 2 ^ a := hm.symm
      rw [this]
      exact factorization_two_choose_half ha
    exact sq_eq_four_of_factorization_two_one hfac1
  rw [← hA, hg0, ← hB, hgm, ← hC, hgk0, hrest, add_zero]
  norm_num

/-! ### 3. Main congruence and the non-divisibility theorem -/

/-- `C(3 * 2^a, 2^a) ≡ 7 (mod 8)` for every `a ≥ 1`. -/
theorem choose_three_pow_two_mod_eight {a : ℕ} (ha : 1 ≤ a) :
    (Nat.choose (3 * 2 ^ a) (2 ^ a) : ZMod 8) = 7 := by
  rw [choose_three_mul_mod_eight ha, central_choose_mod_eight ha]
  norm_num

/-- `Nat.ModEq 8 (C(3*2^a,2^a)) 7` for `a ≥ 1`. -/
theorem choose_three_pow_two_modEq_eight {a : ℕ} (ha : 1 ≤ a) :
    Nat.ModEq 8 (Nat.choose (3 * 2 ^ a) (2 ^ a)) 7 := by
  rw [← ZMod.natCast_eq_natCast_iff]
  exact choose_three_pow_two_mod_eight ha

/-- `C(3*2^a,2^a) - 3 ≡ 4 (mod 8)` for `a ≥ 1`. -/
theorem choose_three_pow_two_sub_three_mod_eight {a : ℕ} (ha : 1 ≤ a) :
    Nat.ModEq 8 (Nat.choose (3 * 2 ^ a) (2 ^ a) - 3) 4 := by
  have h := choose_three_pow_two_modEq_eight ha
  have hC : Nat.choose (3 * 2 ^ a) (2 ^ a) % 8 = 7 := h
  have hCge : 3 ≤ Nat.choose (3 * 2 ^ a) (2 ^ a) := by omega
  rw [Nat.ModEq, Nat.mod_eq_of_lt (by norm_num : 4 < 8)]
  have hdecomp : Nat.choose (3 * 2 ^ a) (2 ^ a) = 8 * (Nat.choose (3 * 2 ^ a) (2 ^ a) / 8) + 7 := by
    have := Nat.div_add_mod (Nat.choose (3 * 2 ^ a) (2 ^ a)) 8
    omega
  omega

/-- **Main theorem (n = 2^a branch):** for `a ≥ 1`, `(2^a)^3` does not divide
`C(3*2^a, 2^a) - 3`. -/
theorem not_dvd_choose_sub_three_of_pow_two {a : ℕ} (ha : 1 ≤ a) :
    ¬ (2 ^ a) ^ 3 ∣ Nat.choose (3 * 2 ^ a) (2 ^ a) - 3 := by
  intro hdvd
  have h8 : 8 ∣ Nat.choose (3 * 2 ^ a) (2 ^ a) - 3 := by
    -- 8 = 2^3 divides 2^(3a) = (2^a)^3, and 3 ≤ 3a
    have hpow : (2 ^ a) ^ 3 = 2 ^ (3 * a) := by rw [← pow_mul, mul_comm]
    have hle : 2 ^ 3 ∣ 2 ^ (3 * a) := Nat.pow_dvd_pow 2 (by omega)
    rw [hpow] at hdvd
    exact dvd_trans (by norm_num : 8 ∣ 2 ^ 3) (dvd_trans hle hdvd)
  have hmod := choose_three_pow_two_sub_three_mod_eight ha
  rw [Nat.ModEq, Nat.mod_eq_of_lt (by norm_num : 4 < 8)] at hmod
  have hzero : (Nat.choose (3 * 2 ^ a) (2 ^ a) - 3) % 8 = 0 := Nat.mod_eq_zero_of_dvd h8
  omega

/-- The statement in terms of `Nat.ModEq`: `¬ Nat.ModEq ((2^a)^3) (C(3*2^a,2^a)) 3`. -/
theorem not_modEq_choose_three_of_pow_two {a : ℕ} (ha : 1 ≤ a) :
    ¬ Nat.ModEq ((2 ^ a) ^ 3) (Nat.choose (3 * 2 ^ a) (2 ^ a)) 3 := by
  intro h
  have hmod := choose_three_pow_two_sub_three_mod_eight ha
  rw [Nat.ModEq, Nat.mod_eq_of_lt (by norm_num : 4 < 8)] at hmod
  have hCge : 3 ≤ Nat.choose (3 * 2 ^ a) (2 ^ a) := by omega
  have hdvd : (2 ^ a) ^ 3 ∣ Nat.choose (3 * 2 ^ a) (2 ^ a) - 3 :=
    (Nat.modEq_iff_dvd' hCge).mp h.symm
  exact not_dvd_choose_sub_three_of_pow_two ha hdvd

end LeanPP

#print axioms LeanPP.choose_three_pow_two_mod_eight
#print axioms LeanPP.not_dvd_choose_sub_three_of_pow_two
#print axioms LeanPP.not_modEq_choose_three_of_pow_two
