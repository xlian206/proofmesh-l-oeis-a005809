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

open Nat
open Finset

namespace LeanP3Pow

def U (e : ℕ) : Finset ℕ := (Finset.Icc 1 (2 * 3 ^ e)).filter (fun u => ¬ 3 ∣ u)

def Np (e : ℕ) : ℕ := ∏ u ∈ U e, (3 ^ (e + 1) - u)

def Dp (e : ℕ) : ℕ := ∏ u ∈ U e, u

/-- Rational product form of A_e = C(3^(e+1)-1, 3^e-1). -/
def B (e : ℕ) : ℚ := ∏ i ∈ Finset.Icc 1 (2 * 3 ^ e), (((3 ^ (e + 1) - i : ℕ)) : ℚ) / (i : ℚ)

lemma choose_sub_one_eq_prod (N k : ℕ) (hk : k ≤ N - 1) :
    (Nat.choose (N - 1) k : ℚ) = ∏ i ∈ Finset.Icc 1 k, (((N - i : ℕ)) : ℚ) / (i : ℚ) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hk' : k ≤ N - 1 := by omega
    have ih' := ih hk'
    have hrec := Nat.choose_succ_right_eq (N - 1) k
    have hmul : ((Nat.choose (N - 1) (k + 1) : ℕ) : ℚ) * ((k : ℚ) + 1) =
        ((Nat.choose (N - 1) k : ℕ) : ℚ) * ((N - (k + 1) : ℕ) : ℚ) := by
      have h := congrArg (fun x : ℕ => (x : ℚ)) hrec
      push_cast at h
      rwa [show ((N - 1 - k : ℕ) : ℚ) = ((N - (k + 1) : ℕ) : ℚ) by congr 1; omega] at h
    have hcast : ((Nat.choose (N - 1) (k + 1) : ℕ) : ℚ) =
        ((Nat.choose (N - 1) k : ℕ) : ℚ) * ((N - (k + 1) : ℕ) : ℚ) / ((k : ℚ) + 1) := by
      rw [eq_div_iff (by positivity)]
      exact hmul
    rw [hcast, ih']
    have hprod := Finset.prod_Icc_succ_top (a := 1) (b := k) (by omega)
      (fun i => (((N - i : ℕ)) : ℚ) / (i : ℚ))
    rw [hprod]
    push_cast
    ring

lemma choose_eq_B (e : ℕ) : (Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1) : ℚ) = B e := by
  let n := 3 ^ (e + 1) - 1
  have hpos : 0 < 3 ^ e := by positivity
  have hk : 3 ^ e - 1 ≤ n := by omega
  have hsym : n - (3 ^ e - 1) = 2 * 3 ^ e := by
    simp only [n]
    have hpow : 3 ^ (e + 1) = 3 * 3 ^ e := by rw [Nat.pow_succ']
    omega
  rw [← Nat.choose_symm hk]
  have hsym' : Nat.choose (3 ^ (e + 1) - 1) (n - (3 ^ e - 1)) =
      Nat.choose (3 ^ (e + 1) - 1) (2 * 3 ^ e) := by rw [hsym]
  rw [hsym']
  have h := choose_sub_one_eq_prod (3 ^ (e + 1)) (2 * 3 ^ e) (by omega)
  simpa [B, n] using h

lemma B_zero : B 0 = 1 := by
  change (∏ i ∈ Finset.Icc 1 2, (((3 ^ 1 - i : ℕ)) : ℚ) / (i : ℚ)) = 1
  have h1 := Finset.prod_Icc_succ_top (a := 1) (b := 1) (by norm_num)
    (fun i => (((3 ^ 1 - i : ℕ)) : ℚ) / (i : ℚ))
  have h0 := Finset.prod_Icc_succ_top (a := 1) (b := 0) (by norm_num)
    (fun i => (((3 ^ 1 - i : ℕ)) : ℚ) / (i : ℚ))
  rw [h1, h0]
  norm_num

lemma P_eq (e : ℕ) : (∏ u ∈ U e, (((3 ^ (e + 1) - u : ℕ)) : ℚ) / (u : ℚ)) =
    (Np e : ℚ) / (Dp e : ℚ) := by
  rw [Np, Dp, Finset.prod_div_distrib]
  simp only [Nat.cast_prod]

/-- Splitting off the factor P_{e+1}: B_{e+1} = B_e * P_{e+1}. -/
lemma B_succ (e : ℕ) :
    B (e + 1) = B e * ((Np (e + 1) : ℚ) / (Dp (e + 1) : ℚ)) := by
  rw [B, B]
  rw [← Finset.prod_filter_mul_prod_filter_not (s := Finset.Icc 1 (2 * 3 ^ (e + 1)))
        (p := fun i => 3 ∣ i)
        (f := fun i => (((3 ^ ((e + 1) + 1) - i : ℕ)) : ℚ) / (i : ℚ))]
  have hdiv : (∏ i ∈ (Finset.Icc 1 (2 * 3 ^ (e + 1))).filter (fun i => 3 ∣ i),
        (((3 ^ ((e + 1) + 1) - i : ℕ)) : ℚ) / (i : ℚ))
      = ∏ u ∈ Finset.Icc 1 (2 * 3 ^ e), (((3 ^ (e + 1) - u : ℕ)) : ℚ) / (u : ℚ) := by
    refine Finset.prod_bij (fun a _ => a / 3) ?_ ?_ ?_ ?_
    · -- membership
      intro a ha
      rw [Finset.mem_filter, Finset.mem_Icc] at ha
      obtain ⟨⟨h1, h2⟩, h3⟩ := ha
      have h3u : 3 * (a / 3) = a := Nat.mul_div_cancel' h3
      have hpow : 3 ^ (e + 1) = 3 * 3 ^ e := by rw [Nat.pow_succ']
      rw [Finset.mem_Icc]
      constructor <;> omega
    · -- injectivity
      intro a1 ha1 a2 ha2 heq
      rw [Finset.mem_filter, Finset.mem_Icc] at ha1 ha2
      obtain ⟨⟨_, _⟩, h31⟩ := ha1
      obtain ⟨⟨_, _⟩, h32⟩ := ha2
      have e1 : 3 * (a1 / 3) = a1 := Nat.mul_div_cancel' h31
      have e2 : 3 * (a2 / 3) = a2 := Nat.mul_div_cancel' h32
      omega
    · -- surjectivity
      intro b hb
      rw [Finset.mem_Icc] at hb
      refine ⟨3 * b, ?_, ?_⟩
      · rw [Finset.mem_filter, Finset.mem_Icc]
        refine ⟨⟨by omega, ?_⟩, ⟨b, rfl⟩⟩
        have hpow : 3 ^ (e + 1) = 3 * 3 ^ e := by rw [Nat.pow_succ']
        omega
      · exact Nat.mul_div_cancel_left b (by norm_num)
    · -- term equality
      intro a ha
      rw [Finset.mem_filter, Finset.mem_Icc] at ha
      obtain ⟨⟨h1, h2⟩, h3⟩ := ha
      have h3u : 3 * (a / 3) = a := Nat.mul_div_cancel' h3
      have hpow : 3 ^ ((e + 1) + 1) = 3 * 3 ^ (e + 1) := by rw [Nat.pow_succ']
      have hle : a / 3 ≤ 3 ^ (e + 1) := by
        have hpow2 : 3 ^ (e + 1) = 3 * 3 ^ e := by rw [Nat.pow_succ']
        omega
      have hsub : 3 ^ ((e + 1) + 1) - a = 3 * (3 ^ (e + 1) - a / 3) := by
        rw [hpow, ← h3u]
        have : 3 * 3 ^ (e + 1) = 3 * (3 ^ (e + 1)) := rfl
        omega
      have hposu : 0 < a / 3 := by omega
      rw [hsub]
      have haeq : (a : ℚ) = ((3 * (a / 3) : ℕ) : ℚ) := by rw [h3u]
      rw [haeq]
      push_cast
      field_simp
  have hP : (∏ x ∈ (Finset.Icc 1 (2 * 3 ^ (e + 1))).filter (fun x => ¬ 3 ∣ x),
        (((3 ^ ((e + 1) + 1) - x : ℕ)) : ℚ) / (x : ℚ))
      = (Np (e + 1) : ℚ) / (Dp (e + 1) : ℚ) := by
    simpa [U] using P_eq (e + 1)
  rw [hdiv, hP]

/-! ### Cardinality of the unit set U k -/

lemma card_U (k : ℕ) (hk : 1 ≤ k) : (U k).card = 4 * 3 ^ (k - 1) := by
  have hpow : 3 ^ k = 3 * 3 ^ (k - 1) := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : k ≠ 0)
    rw [Nat.pow_succ']
    simp
  have hmult : ((Finset.Icc 1 (2 * 3 ^ k)).filter (fun u => 3 ∣ u)).card =
      2 * 3 ^ (k - 1) := by
    have hset : (Finset.Icc 1 (2 * 3 ^ k)).filter (fun u => 3 ∣ u) =
        (Finset.Icc 1 (2 * 3 ^ (k - 1))).image (fun u => 3 * u) := by
      ext x
      simp only [Finset.mem_filter, Finset.mem_Icc, Finset.mem_image]
      constructor
      · rintro ⟨⟨h1, h2⟩, h3⟩
        have hx : 3 * (x / 3) = x := Nat.mul_div_cancel' h3
        refine ⟨x / 3, ⟨?_, ?_⟩, hx⟩
        · omega
        · omega
      · rintro ⟨u, ⟨h1, h2⟩, rfl⟩
        refine ⟨⟨by omega, ?_⟩, ⟨u, rfl⟩⟩
        omega
    rw [hset]
    have hinj : Set.InjOn (fun u : ℕ => 3 * u) ↑(Finset.Icc 1 (2 * 3 ^ (k - 1))) := by
      intro a ha b hb hab
      simp only [Finset.mem_coe, Finset.mem_Icc] at ha hb
      change 3 * a = 3 * b at hab
      omega
    rw [Finset.card_image_of_injOn hinj, Nat.card_Icc]
    omega
  rw [U]
  have h := Finset.card_filter_add_card_filter_not
    (s := Finset.Icc 1 (2 * 3 ^ k)) (p := fun u => 3 ∣ u)
  rw [hmult, Nat.card_Icc] at h
  omega

lemma even_card_U (k : ℕ) (hk : 1 ≤ k) : Even (U k).card := by
  rw [card_U k hk]
  exact ⟨2 * 3 ^ (k - 1), by ring⟩

/-! ### Base values -/

lemma Np_zero : Np 0 = 2 := by decide
lemma Dp_zero : Dp 0 = 2 := by decide
lemma Np_one : Np 1 = 1120 := by decide
lemma Dp_one : Dp 1 = 40 := by decide
lemma Np_two_modEq : Np 2 ≡ Dp 2 [MOD 81] := by decide

lemma Dp_pos (k : ℕ) : 0 < Dp k := by
  rw [Dp]
  apply Finset.prod_pos
  intro u hu
  exact (Finset.mem_Icc.mp (Finset.mem_filter.mp hu).1).1

/-! ### 3-adic congruence P_k ≡ 1 (mod 81) for k ≥ 2 -/

lemma Np_modEq_Dp_ge3 (k : ℕ) (hk : 3 ≤ k) : Np k ≡ Dp k [MOD 81] := by
  apply (ZMod.natCast_eq_natCast_iff (Np k) (Dp k) 81).mp
  rw [Np, Dp]
  simp only [Nat.cast_prod]
  have hzero : ((3 ^ (k + 1) : ℕ) : ZMod 81) = 0 := by
    rw [ZMod.natCast_eq_zero_iff]
    have h : 3 ^ 4 ∣ 3 ^ (k + 1) := Nat.pow_dvd_pow 3 (by omega : 4 ≤ k + 1)
    have h81 : (81 : ℕ) = 3 ^ 4 := by norm_num
    rwa [h81]
  have hterm : ∀ u ∈ U k, ((3 ^ (k + 1) - u : ℕ) : ZMod 81) = -(u : ZMod 81) := by
    intro u hu
    have huI : u ∈ Finset.Icc 1 (2 * 3 ^ k) := (Finset.mem_filter.mp hu).1
    rw [Finset.mem_Icc] at huI
    have hle : u ≤ 3 ^ (k + 1) := by
      have hpow : 3 ^ (k + 1) = 3 * 3 ^ k := by rw [Nat.pow_succ']
      omega
    rw [Nat.cast_sub hle, hzero]
    ring
  rw [Finset.prod_congr rfl hterm, Finset.prod_neg]
  rw [Even.neg_one_pow (even_card_U k (by omega))]
  simp

lemma Np_modEq_Dp (k : ℕ) (hk : 2 ≤ k) : Np k ≡ Dp k [MOD 81] := by
  rcases Nat.lt_or_ge k 3 with hlt | hge
  · interval_cases k
    · exact Np_two_modEq
  · exact Np_modEq_Dp_ge3 k hge

/-! ### Coprimality of D with 3 -/

lemma not_three_dvd_finset_prod {s : Finset ℕ} {f : ℕ → ℕ}
    (h : ∀ x ∈ s, ¬ 3 ∣ f x) : ¬ 3 ∣ ∏ x ∈ s, f x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha]
    intro hdvd
    rcases (Nat.prime_three.dvd_mul).mp hdvd with h1 | h2
    · exact h a (Finset.mem_insert_self a s) h1
    · exact ih (fun x hx => h x (Finset.mem_insert_of_mem hx)) h2

lemma not_three_dvd_Dp (k : ℕ) : ¬ 3 ∣ Dp k := by
  rw [Dp]
  apply not_three_dvd_finset_prod
  intro u hu
  exact (Finset.mem_filter.mp hu).2

lemma not_three_dvd_prod_Dp_range (e : ℕ) :
    ¬ 3 ∣ ∏ k ∈ Finset.range (e + 1), Dp k := by
  apply not_three_dvd_finset_prod
  intro k hk
  exact not_three_dvd_Dp k

/-! ### Product formula for B_e and the congruence A_e ≡ 28 (mod 81) -/

lemma B_eq_prod_ratio (e : ℕ) :
    B e = ∏ k ∈ Finset.range (e + 1), ((Np k : ℚ) / (Dp k : ℚ)) := by
  induction e with
  | zero =>
    rw [B_zero, Finset.prod_range_one, Np_zero, Dp_zero]
    norm_num
  | succ e ih =>
    rw [B_succ e, ih, Finset.prod_range_succ (fun k => (Np k : ℚ) / (Dp k : ℚ)) (e + 1)]

lemma prod_Np_modEq (e : ℕ) (he : 1 ≤ e) :
    (∏ k ∈ Finset.range (e + 1), Np k) ≡ 28 * (∏ k ∈ Finset.range (e + 1), Dp k) [MOD 81] := by
  induction e, he using Nat.le_induction with
  | base => decide
  | succ e he ih =>
    rw [Finset.prod_range_succ (fun k => Np k) (e + 1),
        Finset.prod_range_succ (fun k => Dp k) (e + 1)]
    have hstep := Np_modEq_Dp (e + 1) (by omega)
    have hm := ih.mul hstep
    simpa [mul_assoc] using hm

lemma choose_mul_prod_Dp_eq (e : ℕ) :
    Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1) *
        (∏ k ∈ Finset.range (e + 1), Dp k) =
      ∏ k ∈ Finset.range (e + 1), Np k := by
  have hQ : ((Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1) : ℕ) : ℚ) *
      ((∏ k ∈ Finset.range (e + 1), Dp k : ℕ) : ℚ) =
      ((∏ k ∈ Finset.range (e + 1), Np k : ℕ) : ℚ) := by
    rw [choose_eq_B e, B_eq_prod_ratio e, Finset.prod_div_distrib]
    rw [Nat.cast_prod, Nat.cast_prod]
    have hDne : (∏ k ∈ Finset.range (e + 1), (Dp k : ℚ)) ≠ 0 := by
      rw [Finset.prod_ne_zero_iff]
      intro k hk
      exact_mod_cast (Nat.ne_of_gt (Dp_pos k))
    rw [div_mul_cancel₀ _ hDne]
  have hQ' : ((Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1) *
      (∏ k ∈ Finset.range (e + 1), Dp k) : ℕ) : ℚ) =
      ((∏ k ∈ Finset.range (e + 1), Np k : ℕ) : ℚ) := by
    rw [Nat.cast_mul]
    exact hQ
  exact_mod_cast hQ'

lemma choose_modEq_28 (e : ℕ) (he : 1 ≤ e) :
    Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1) ≡ 28 [MOD 81] := by
  let A := Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1)
  let N := ∏ k ∈ Finset.range (e + 1), Np k
  let D := ∏ k ∈ Finset.range (e + 1), Dp k
  have hAD : A * D = N := choose_mul_prod_Dp_eq e
  have hcong : N ≡ 28 * D [MOD 81] := prod_Np_modEq e he
  have hADcong : A * D ≡ 28 * D [MOD 81] := by rw [hAD]; exact hcong
  have hDcong : D * A ≡ D * 28 [MOD 81] := by
    rw [mul_comm D A, mul_comm D 28]
    exact hADcong
  have hD3 : ¬ 3 ∣ D := not_three_dvd_prod_Dp_range e
  have hcop : Nat.Coprime 81 D := by
    have h3 : Nat.Coprime 3 D := Nat.prime_three.coprime_iff_not_dvd.mpr hD3
    have h4 : Nat.Coprime (3 ^ 4) D :=
      (Nat.coprime_pow_left_iff (by norm_num : 0 < 4) 3 D).mpr h3
    have h81 : (81 : ℕ) = 3 ^ 4 := by norm_num
    rw [h81]
    exact h4
  have hgcd : Nat.gcd 81 D = 1 := Nat.coprime_iff_gcd_eq_one.mp hcop
  have hcancel := Nat.ModEq.cancel_left_div_gcd (m := 81) (c := D) (a := A) (b := 28)
    (by norm_num) hDcong
  rw [hgcd] at hcancel
  simpa [A] using hcancel

theorem pow_three_not_dvd (e : ℕ) (he : 2 ≤ e) :
    ¬ (3 ^ e) ^ 3 ∣ Nat.choose (3 * 3 ^ e) (3 ^ e) - 3 := by
  intro h
  let A := Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1)
  have hA : A ≡ 28 [MOD 81] := choose_modEq_28 e (by omega)
  have hAmod : A % 81 = 28 := by
    have h := hA
    unfold Nat.ModEq at h
    simpa using h
  have hApos : 0 < A := Nat.choose_pos (by
    have hpow : 3 ^ (e + 1) = 3 * 3 ^ e := by rw [Nat.pow_succ']
    omega)
  have hch : Nat.choose (3 * 3 ^ e) (3 ^ e) = 3 * A := by
    have hpow : 3 * 3 ^ e = 3 ^ (e + 1) := by rw [Nat.pow_succ']
    rw [Nat.choose_mul_right (m := 3) (n := 3 ^ e) (by positivity)]
    rw [hpow]
  rw [hch] at h
  have h3pow : (3 : ℕ) ^ 5 ∣ (3 ^ e) ^ 3 := by
    have he3 : (3 ^ e) ^ 3 = 3 ^ (3 * e) := by rw [← pow_mul, mul_comm e 3]
    rw [he3]
    exact Nat.pow_dvd_pow 3 (by omega : 5 ≤ 3 * e)
  have hsub : 3 * A - 3 = 3 * (A - 1) := by omega
  have hdvd5 : (3 : ℕ) ^ 5 ∣ 3 * (A - 1) := by
    rw [hsub] at h
    exact dvd_trans h3pow h
  have h4 : (3 : ℕ) ^ 4 ∣ A - 1 := by
    have h35 : (3 : ℕ) ^ 5 = 3 * 3 ^ 4 := by norm_num
    rw [h35] at hdvd5
    exact (Nat.mul_dvd_mul_iff_left (by norm_num : 0 < 3)).mp hdvd5
  have h81 : (81 : ℕ) ∣ A - 1 := by simpa using h4
  have h0 : A - 1 ≡ 0 [MOD 81] := Nat.modEq_zero_iff_dvd.mpr h81
  have h1 : A ≡ 1 [MOD 81] := by
    have := h0.add_right 1
    rwa [Nat.sub_add_cancel (by omega : 1 ≤ A)] at this
  have h1mod : A % 81 = 1 := by
    have h := h1
    unfold Nat.ModEq at h
    simpa using h
  omega

end LeanP3Pow

namespace LeanP3Full

open LeanP3 LeanP3Pow

/-- Complete characterization: for n > 1 with 3 ∣ n,
    n^3 ∣ C(3n,n) − 3  ⟺  n = 3 (which is prime). -/
theorem div_iff_eq_three (n : ℕ) (hn1 : 1 < n) (hn3 : 3 ∣ n) :
    n ^ 3 ∣ Nat.choose (3 * n) n - 3 ↔ n = 3 := by
  constructor
  · intro h
    by_contra hne
    have hn0 : n ≠ 0 := by omega
    obtain ⟨e, m, hm3, hn⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn0 3 (by decide)
    have he1 : 1 ≤ e := by
      rcases Nat.eq_zero_or_pos e with he0 | hepos
      · exfalso
        apply hm3
        have hn' : n = m := by rw [hn, he0, pow_zero, one_mul]
        rw [← hn']
        exact hn3
      · exact hepos
    rcases Nat.lt_or_ge 1 m with hm1 | hml
    · -- m > 1: n is not a pure power of 3
      have hnpow : ¬ ∃ k, n = 3 ^ k := by
        rintro ⟨k, hk⟩
        have hk2 : 3 ^ k = 3 ^ e * m := by rw [← hk, hn]
        have hd : 3 ^ e ∣ 3 ^ k := by rw [hk2]; exact dvd_mul_right _ _
        have hke : e ≤ k := (Nat.pow_dvd_pow_iff_le_right (by norm_num)).mp hd
        have hk' : k = e + (k - e) := by omega
        rw [hk', pow_add] at hk2
        have hme : m = 3 ^ (k - e) :=
          (Nat.eq_of_mul_eq_mul_left (n := 3 ^ e) (by positivity) (by rw [hk2])).symm
        rcases Nat.eq_zero_or_pos (k - e) with hk0 | hkpos
        · rw [hk0, pow_zero] at hme
          omega
        · obtain ⟨k'', hk''⟩ : ∃ k'', k - e = k'' + 1 := ⟨k - e - 1, by omega⟩
          rw [hk''] at hme
          exact hm3 ⟨3 ^ k'', hme.trans (Nat.pow_succ' (m := 3) (n := k''))⟩
      exact LeanP3.three_dvd_not_pow_three_not_dvd n hn3 hn0 hnpow h
    · -- m = 1: n = 3^e pure power
      have hm : m = 1 := by omega
      rw [hm, mul_one] at hn
      rcases e with _ | _ | k
      · rw [hn] at hn1
        norm_num at hn1
      · rw [hn] at hne
        norm_num at hne
      · exact LeanP3Pow.pow_three_not_dvd (k + 2) (by omega)
          (by simpa [hn] using h)
  · intro hn
    rw [hn]
    decide

end LeanP3Full
