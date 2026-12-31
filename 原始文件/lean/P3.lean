import Mathlib

open Nat

namespace LeanP3

/-- Core identity: C(3n,n) = 3 * C(3n-1,n-1) for n ≠ 0. -/
lemma choose_three_mul (n : ℕ) (hn : n ≠ 0) :
    Nat.choose (3 * n) n = 3 * Nat.choose (3 * n - 1) (n - 1) := by
  simpa using Nat.choose_mul_right (m := 3) (n := n) hn

/-- Lucas recursion specialized: if N ≡ K ≡ 2 mod 3, then
C(N,K) ≡ C(N/3,K/3) mod 3. -/
lemma choose_step_two_two_mod3 {N K : ℕ} (hN : N % 3 = 2) (hK : K % 3 = 2) :
    Nat.choose N K ≡ Nat.choose (N / 3) (K / 3) [MOD 3] := by
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have h := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := N) (k := K) (p := 3)
  rw [hN, hK] at h
  simpa using h

/-- Iterated reduction: for m ≥ 1 and k ≥ 1,
C(3^k m - 1, 3^(k-1) m - 1) ≡ C(3m - 1, m - 1) mod 3. -/
lemma choose_iterate_mod3 (m : ℕ) (hm : 1 ≤ m) :
    ∀ k : ℕ, 1 ≤ k →
      Nat.choose (3 ^ k * m - 1) (3 ^ (k - 1) * m - 1) ≡
        Nat.choose (3 * m - 1) (m - 1) [MOD 3]
  | 0, h => by omega
  | 1, _ => by simp [Nat.ModEq]
  | k + 2, _ => by
      have hdivN : (3 ^ (k + 2) * m - 1) / 3 = 3 ^ (k + 1) * m - 1 := by
        have h : 3 ^ (k + 2) * m = 3 * (3 ^ (k + 1) * m) := by
          rw [_root_.pow_succ']; ring
        rw [h]
        have h1 : 0 < m := by omega
        have hpos : 0 < 3 ^ (k + 1) * m := by positivity
        omega
      have hdivK : (3 ^ (k + 1) * m - 1) / 3 = 3 ^ k * m - 1 := by
        have h : 3 ^ (k + 1) * m = 3 * (3 ^ k * m) := by
          rw [_root_.pow_succ']; ring
        rw [h]
        have h1 : 0 < m := by omega
        have hpos : 0 < 3 ^ k * m := by positivity
        omega
      have hmodN : (3 ^ (k + 2) * m - 1) % 3 = 2 := by
        have h : 3 ^ (k + 2) * m = 3 * (3 ^ (k + 1) * m) := by
          rw [_root_.pow_succ']; ring
        rw [h]
        have h1 : 0 < m := by omega
        have hpos : 0 < 3 ^ (k + 1) * m := by positivity
        omega
      have hmodK : (3 ^ (k + 1) * m - 1) % 3 = 2 := by
        have h : 3 ^ (k + 1) * m = 3 * (3 ^ k * m) := by
          rw [_root_.pow_succ']; ring
        rw [h]
        have h1 : 0 < m := by omega
        have hpos : 0 < 3 ^ k * m := by positivity
        omega
      have hs := choose_step_two_two_mod3 hmodN hmodK
      rw [hdivN, hdivK] at hs
      have ih := choose_iterate_mod3 m hm (k + 1) (by omega)
      have hk : k + 2 - 1 = k + 1 := by omega
      simpa [hk] using hs.trans ih

/-- Reduction from n = 3^e m (e ≥ 1) to m. -/
lemma choose_reduce_pow_mul_mod3 {e m : ℕ} (he : 1 ≤ e) (hm : 1 ≤ m) :
    Nat.choose (3 * (3 ^ e * m) - 1) (3 ^ e * m - 1) ≡
      Nat.choose (3 * m - 1) (m - 1) [MOD 3] := by
  have h1 : 3 * (3 ^ e * m) - 1 = 3 ^ (e + 1) * m - 1 := by
    rw [_root_.pow_succ']; ring
  rw [h1]
  have h2 : e + 1 - 1 = e := by omega
  simpa [h2] using choose_iterate_mod3 m hm (e + 1) (by omega)

/-- Case m ≡ 1 mod 3, m > 1: C(3m-1,m-1) ≡ 0 mod 3. -/
lemma choose_mod3_of_mod1 {m : ℕ} (hm : m % 3 = 1) (hm1 : 1 < m) :
    Nat.choose (3 * m - 1) (m - 1) ≡ 0 [MOD 3] := by
  obtain ⟨q, rfl⟩ : ∃ q, m = 3 * q + 1 := ⟨m / 3, by omega⟩
  have hq0 : q ≠ 0 := by omega
  have hN : 3 * (3 * q + 1) - 1 = 9 * q + 2 := by omega
  have hK : 3 * q + 1 - 1 = 3 * q := by omega
  rw [hN, hK]
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have h := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := 9 * q + 2) (k := 3 * q) (p := 3)
  have hmodN : (9 * q + 2) % 3 = 2 := by omega
  have hmodK : (3 * q) % 3 = 0 := by omega
  have hdivN : (9 * q + 2) / 3 = 3 * q := by omega
  have hdivK : (3 * q) / 3 = q := by omega
  rw [hmodN, hmodK, hdivN, hdivK] at h
  have h' : Nat.choose (9 * q + 2) (3 * q) ≡ Nat.choose (3 * q) q [MOD 3] := by
    simpa using h
  have hcore := choose_three_mul q hq0
  have hdvd : 3 ∣ Nat.choose (3 * q) q := ⟨Nat.choose (3 * q - 1) (q - 1), hcore⟩
  have hzero : Nat.choose (3 * q) q ≡ 0 [MOD 3] := Nat.modEq_zero_iff_dvd.mpr hdvd
  exact h'.trans hzero

/-- g(q) = C(3q+1,q) is 0 or 1 mod 3. -/
lemma choose_three_mul_add_one_mod3 (q : ℕ) :
    Nat.choose (3 * q + 1) q ≡ 0 [MOD 3] ∨ Nat.choose (3 * q + 1) q ≡ 1 [MOD 3] := by
  induction q using Nat.strong_induction_on with
  | _ q ih =>
    rcases q with _ | q'
    · right; exact Nat.ModEq.refl _
    · have hmod : (q' + 1) % 3 = 0 ∨ (q' + 1) % 3 = 1 ∨ (q' + 1) % 3 = 2 := by omega
      rcases hmod with h0 | h1 | h2
      · -- q ≡ 0 mod 3, q = 3r, r ≥ 1
        obtain ⟨r, hr⟩ : ∃ r, q' + 1 = 3 * r := ⟨(q' + 1) / 3, by omega⟩
        have hr0 : r ≠ 0 := by omega
        have hN : 3 * (3 * r) + 1 = 9 * r + 1 := by ring
        rw [hr, hN]
        have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
        have h := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := 9 * r + 1) (k := 3 * r) (p := 3)
        have hmodN : (9 * r + 1) % 3 = 1 := by omega
        have hmodK : (3 * r) % 3 = 0 := by omega
        have hdivN : (9 * r + 1) / 3 = 3 * r := by omega
        have hdivK : (3 * r) / 3 = r := by omega
        rw [hmodN, hmodK, hdivN, hdivK] at h
        have h' : Nat.choose (9 * r + 1) (3 * r) ≡ Nat.choose (3 * r) r [MOD 3] := by
          simpa using h
        have hcore := choose_three_mul r hr0
        have hdvd : 3 ∣ Nat.choose (3 * r) r := ⟨Nat.choose (3 * r - 1) (r - 1), hcore⟩
        have hzero : Nat.choose (3 * r) r ≡ 0 [MOD 3] := Nat.modEq_zero_iff_dvd.mpr hdvd
        exact Or.inl (h'.trans hzero)
      · -- q ≡ 1 mod 3, q = 3r+1
        obtain ⟨r, hr⟩ : ∃ r, q' + 1 = 3 * r + 1 := ⟨(q' + 1) / 3, by omega⟩
        have hrlt : r < q' + 1 := by omega
        have hN : 3 * (3 * r + 1) + 1 = 9 * r + 4 := by ring
        rw [hr, hN]
        have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
        have h := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := 9 * r + 4) (k := 3 * r + 1) (p := 3)
        have hmodN : (9 * r + 4) % 3 = 1 := by omega
        have hmodK : (3 * r + 1) % 3 = 1 := by omega
        have hdivN : (9 * r + 4) / 3 = 3 * r + 1 := by omega
        have hdivK : (3 * r + 1) / 3 = r := by omega
        rw [hmodN, hmodK, hdivN, hdivK] at h
        have h' : Nat.choose (9 * r + 4) (3 * r + 1) ≡ Nat.choose (3 * r + 1) r [MOD 3] := by
          simpa using h
        rcases ih r hrlt with h0 | h1
        · exact Or.inl (h'.trans h0)
        · exact Or.inr (h'.trans h1)
      · -- q ≡ 2 mod 3, q = 3r+2
        obtain ⟨r, hr⟩ : ∃ r, q' + 1 = 3 * r + 2 := ⟨(q' + 1) / 3, by omega⟩
        have hN : 3 * (3 * r + 2) + 1 = 9 * r + 7 := by ring
        rw [hr, hN]
        have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
        have h := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := 9 * r + 7) (k := 3 * r + 2) (p := 3)
        have hmodN : (9 * r + 7) % 3 = 1 := by omega
        have hmodK : (3 * r + 2) % 3 = 2 := by omega
        have hdivN : (9 * r + 7) / 3 = 3 * r + 2 := by omega
        have hdivK : (3 * r + 2) / 3 = r := by omega
        rw [hmodN, hmodK, hdivN, hdivK] at h
        have h' : Nat.choose (9 * r + 7) (3 * r + 2) ≡ 0 [MOD 3] := by
          simpa using h
        exact Or.inl h'

/-- Case m ≡ 2 mod 3: C(3m-1,m-1) ≡ 0 or 2 mod 3. -/
lemma choose_mod3_of_mod2 {m : ℕ} (hm : m % 3 = 2) :
    Nat.choose (3 * m - 1) (m - 1) ≡ 0 [MOD 3] ∨
      Nat.choose (3 * m - 1) (m - 1) ≡ 2 [MOD 3] := by
  obtain ⟨q, rfl⟩ : ∃ q, m = 3 * q + 2 := ⟨m / 3, by omega⟩
  have hN : 3 * (3 * q + 2) - 1 = 9 * q + 5 := by omega
  have hK : 3 * q + 2 - 1 = 3 * q + 1 := by omega
  rw [hN, hK]
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have h := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n := 9 * q + 5) (k := 3 * q + 1) (p := 3)
  have hmodN : (9 * q + 5) % 3 = 2 := by omega
  have hmodK : (3 * q + 1) % 3 = 1 := by omega
  have hdivN : (9 * q + 5) / 3 = 3 * q + 1 := by omega
  have hdivK : (3 * q + 1) / 3 = q := by omega
  rw [hmodN, hmodK, hdivN, hdivK] at h
  have h' : Nat.choose (9 * q + 5) (3 * q + 1) ≡ 2 * Nat.choose (3 * q + 1) q [MOD 3] := by
    simpa using h
  rcases choose_three_mul_add_one_mod3 q with hg | hg
  · left
    have h2 := hg.mul_left 2
    have h2' : 2 * Nat.choose (3 * q + 1) q ≡ 0 [MOD 3] := by simpa using h2
    exact h'.trans h2'
  · right
    have h2 := hg.mul_left 2
    have h2' : 2 * Nat.choose (3 * q + 1) q ≡ 2 [MOD 3] := by simpa using h2
    exact h'.trans h2'

/-- For m > 1 coprime to 3, C(3m-1,m-1) is not 1 mod 3. -/
lemma choose_three_mul_sub_one_mod3_ne_one {m : ℕ} (hm1 : 1 < m) (h3 : ¬ 3 ∣ m) :
    Nat.choose (3 * m - 1) (m - 1) % 3 ≠ 1 := by
  have hm : m % 3 = 1 ∨ m % 3 = 2 := by omega
  rcases hm with h | h
  · have hz := choose_mod3_of_mod1 h hm1
    have hz' : Nat.choose (3 * m - 1) (m - 1) % 3 = 0 := hz
    omega
  · rcases choose_mod3_of_mod2 h with hz | hz
    · have hz' : Nat.choose (3 * m - 1) (m - 1) % 3 = 0 := hz
      omega
    · have hz' : Nat.choose (3 * m - 1) (m - 1) % 3 = 2 := hz
      omega

/-- Main partial result: if 3 ∣ n, n ≠ 0, and n is not a power of 3, then
n^3 does not divide C(3n,n) - 3. -/
theorem three_dvd_not_pow_three_not_dvd (n : ℕ) (hn3 : 3 ∣ n) (hn0 : n ≠ 0)
    (hpow : ¬ ∃ e, n = 3 ^ e) :
    ¬ n ^ 3 ∣ Nat.choose (3 * n) n - 3 := by
  obtain ⟨e, m, hm3, hn⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn0 3 (by decide)
  have he : 1 ≤ e := by
    rcases Nat.eq_zero_or_pos e with he0 | hpos
    · exfalso
      rw [he0] at hn
      simp at hn
      apply hm3
      rw [← hn]
      exact hn3
    · exact hpos
  have hm_ne : m ≠ 0 := by
    intro h
    apply hn0
    rw [hn, h, mul_zero]
  have hm_ge : 1 ≤ m := Nat.one_le_iff_ne_zero.mpr hm_ne
  have hm1 : 1 < m := by
    rcases Nat.lt_or_ge 1 m with h | h
    · exact h
    · exfalso
      apply hpow
      refine ⟨e, ?_⟩
      rw [hn]
      have hm_eq : m = 1 := by omega
      rw [hm_eq, mul_one]
  have hred : Nat.choose (3 * n - 1) (n - 1) ≡ Nat.choose (3 * m - 1) (m - 1) [MOD 3] := by
    rw [hn]
    exact choose_reduce_pow_mul_mod3 he hm_ge
  have ha_ne : Nat.choose (3 * n - 1) (n - 1) % 3 ≠ 1 := by
    have hred' : Nat.choose (3 * n - 1) (n - 1) % 3 =
        Nat.choose (3 * m - 1) (m - 1) % 3 := hred
    have hm_ne1 := choose_three_mul_sub_one_mod3_ne_one hm1 hm3
    omega
  have hcore := choose_three_mul n hn0
  have h9 : 9 ∣ n ^ 3 := by
    obtain ⟨k, rfl⟩ := hn3
    exact ⟨3 * k ^ 3, by ring⟩
  intro h
  rw [hcore] at h
  have ha_pos : 1 ≤ Nat.choose (3 * n - 1) (n - 1) := by
    have hlt : n - 1 ≤ 3 * n - 1 := by omega
    have := Nat.choose_pos hlt
    omega
  have h9a : 9 ∣ 3 * Nat.choose (3 * n - 1) (n - 1) - 3 := dvd_trans h9 h
  have hsub : 3 * Nat.choose (3 * n - 1) (n - 1) - 3 =
      3 * (Nat.choose (3 * n - 1) (n - 1) - 1) := by omega
  rw [hsub] at h9a
  have h33 : 3 * 3 ∣ 3 * (Nat.choose (3 * n - 1) (n - 1) - 1) := by simpa using h9a
  have h3 : 3 ∣ Nat.choose (3 * n - 1) (n - 1) - 1 :=
    (Nat.mul_dvd_mul_iff_left (by norm_num : 0 < 3)).mp h33
  obtain ⟨t, ht⟩ := h3
  have ha1 : Nat.choose (3 * n - 1) (n - 1) = 3 * t + 1 := by omega
  have : Nat.choose (3 * n - 1) (n - 1) % 3 = 1 := by
    rw [ha1]
    omega
  exact ha_ne this

end LeanP3
