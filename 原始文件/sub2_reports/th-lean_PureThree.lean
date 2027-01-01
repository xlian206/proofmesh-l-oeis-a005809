import Mathlib

open Nat Finset

namespace LeanPureThree

/-! ## Basic helper lemmas -/

lemma one_le_pow_three (n : ℕ) : 1 ≤ 3 ^ n := by
  have h : 0 < 3 ^ n := pow_pos (by norm_num : (0 : ℕ) < 3) n
  omega

lemma pow_three_succ (e : ℕ) : 3 ^ (e + 1) = 3 * 3 ^ e := _root_.pow_succ' 3 e

lemma pow_three_eq (e : ℕ) (he : 1 ≤ e) : 3 ^ e = 3 * 3 ^ (e - 1) := by
  obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
  rw [show e' + 1 - 1 = e' by omega, _root_.pow_succ']

/-! ## Part 1: product formula for binomial coefficients over ℚ -/

/-- For `M ≥ 1` and `k ≤ M - 1`,
`C(M-1, k) = ∏_{i=1}^{k} (M - i)/i` in `ℚ`. -/
lemma choose_prod (M k : ℕ) (hM : 1 ≤ M) (hk : k ≤ M - 1) :
    (Nat.choose (M - 1) k : ℚ) =
      ∏ i ∈ Finset.Ioc 0 k, (((M : ℚ) - (i : ℚ)) / (i : ℚ)) := by
  induction k with
  | zero =>
      simp
  | succ k ih =>
      have hk' : k ≤ M - 1 := by omega
      have hins : Finset.Ioc 0 (k + 1) = insert (k + 1) (Finset.Ioc 0 k) := by
        exact (Finset.insert_Ioc_right_eq_Ioc_add_one (a := 0) (b := k) (by omega : 0 ≤ k)).symm
      have hch := Nat.choose_succ_right_eq (M - 1) k
      have hsub : (M - 1) - k = M - (k + 1) := by omega
      rw [hsub] at hch
      have hq : ((Nat.choose (M - 1) (k + 1) : ℕ) : ℚ) * ((k + 1 : ℕ) : ℚ)
          = ((Nat.choose (M - 1) k : ℕ) : ℚ) * ((M - (k + 1) : ℕ) : ℚ) := by
        exact_mod_cast hch
      have hne : ((k + 1 : ℕ) : ℚ) ≠ 0 := by positivity
      have hsubq : ((M - (k + 1) : ℕ) : ℚ) = (M : ℚ) - ((k + 1 : ℕ) : ℚ) := by
        exact Nat.cast_sub (by omega : k + 1 ≤ M)
      have hq2 : ((Nat.choose (M - 1) (k + 1) : ℕ) : ℚ)
          = ((Nat.choose (M - 1) k : ℕ) : ℚ) *
              (((M : ℚ) - ((k + 1 : ℕ) : ℚ)) / ((k + 1 : ℕ) : ℚ)) := by
        rw [← hsubq]
        field_simp [hne]
        exact hq
      rw [hins, Finset.prod_insert (by simp)]
      rw [← ih hk', mul_comm]
      exact hq2

/-! ## Part 2: the level-`e` sets and the product recurrence -/

/-- The set of positive integers `u ≤ 2·3^e` not divisible by 3. -/
def U (e : ℕ) : Finset ℕ := (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun u => ¬ 3 ∣ u)

/-- The rational product at level `e`. -/
def Q (e : ℕ) : ℚ :=
  ∏ u ∈ U e, (((3 ^ (e + 1) : ℕ) : ℚ) - (u : ℚ)) / (u : ℚ)

/-- Numerator of the level-`e` product. -/
def N (e : ℕ) : ℕ := ∏ u ∈ U e, (3 ^ (e + 1) - u)

/-- Denominator of the level-`e` product. -/
def D (e : ℕ) : ℕ := ∏ u ∈ U e, u

/-- Splitting the product `A_e = ∏_{i=1}^{2·3^e} (3^{e+1}-i)/i` by divisibility of `i` by 3. -/
lemma splitting (e : ℕ) (he : 1 ≤ e) :
    (Nat.choose (3 ^ (e + 1) - 1) (2 * 3 ^ e) : ℚ) =
      Q e * (Nat.choose (3 ^ e - 1) (2 * 3 ^ (e - 1)) : ℚ) := by
  have hpow := pow_three_eq e he
  have hK : 2 * 3 ^ e = 3 * (2 * 3 ^ (e - 1)) := by rw [hpow]; ring
  have hk1 : 2 * 3 ^ e ≤ 3 ^ (e + 1) - 1 := by
    have h : 3 ^ (e + 1) = 3 * 3 ^ e := pow_three_succ e
    have hpos : 1 ≤ 3 ^ e := one_le_pow_three e
    omega
  have hk2 : 2 * 3 ^ (e - 1) ≤ 3 ^ e - 1 := by
    have hpos : 1 ≤ 3 ^ (e - 1) := one_le_pow_three (e - 1)
    omega
  rw [choose_prod (3 ^ (e + 1)) (2 * 3 ^ e) (one_le_pow_three _) hk1,
      choose_prod (3 ^ e) (2 * 3 ^ (e - 1)) (one_le_pow_three _) hk2]
  set f : ℕ → ℚ := fun i => (((3 ^ (e + 1) : ℕ) : ℚ) - (i : ℚ)) / (i : ℚ) with hf
  change (∏ i ∈ Finset.Ioc 0 (2 * 3 ^ e), f i) =
      Q e * ∏ i ∈ (Finset.Ioc 0 (2 * 3 ^ (e - 1)) : Finset ℕ),
        (((3 ^ e : ℕ) : ℚ) - (i : ℚ)) / (i : ℚ)
  have hsplit := Finset.prod_filter_mul_prod_filter_not
      (Finset.Ioc 0 (2 * 3 ^ e)) (fun i => 3 ∣ i) f
  rw [← hsplit]
  have hdivprod :
      ∏ i ∈ (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun i => 3 ∣ i), f i
        = ∏ i ∈ (Finset.Ioc 0 (2 * 3 ^ (e - 1)) : Finset ℕ),
            (((3 ^ e : ℕ) : ℚ) - (i : ℚ)) / (i : ℚ) := by
    have himg : (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun i => 3 ∣ i)
        = (Finset.Ioc 0 (2 * 3 ^ (e - 1))).image (fun j => 3 * j) := by
      ext i
      simp only [Finset.mem_filter, Finset.mem_Ioc, Finset.mem_image]
      constructor
      · rintro ⟨⟨hi0, hiK⟩, j, rfl⟩
        refine ⟨j, ⟨by omega, ?_⟩, rfl⟩
        rw [hK] at hiK
        omega
      · rintro ⟨j, ⟨hj0, hjK⟩, rfl⟩
        refine ⟨⟨by omega, ?_⟩, ⟨j, rfl⟩⟩
        rw [hK]
        omega
    rw [himg, Finset.prod_image]
    · apply Finset.prod_congr rfl
      intro j hj
      simp only [Finset.mem_Ioc] at hj
      have hj0 : (j : ℚ) ≠ 0 := by
        have hjn : j ≠ 0 := by omega
        exact_mod_cast hjn
      simp only [f]
      have hcast : (((3 ^ (e + 1) : ℕ) : ℚ)) = 3 * ((3 ^ e : ℕ) : ℚ) := by
        have h : 3 ^ (e + 1) = 3 * 3 ^ e := pow_three_succ e
        rw [h]; push_cast; ring
      have h3j : ((3 * j : ℕ) : ℚ) = 3 * (j : ℚ) := by push_cast; ring
      rw [hcast, h3j]
      field_simp [hj0]
    · intro a ha b hb hab
      simp only [Finset.mem_coe, Finset.mem_Ioc] at ha hb
      change 3 * a = 3 * b at hab
      omega
  rw [hdivprod]
  have hQeq : ∏ i ∈ (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun i => ¬ 3 ∣ i), f i = Q e := by
    simp only [Q, U, f]
  rw [hQeq]
  ring

/-! ## Part 3: `Q e = N e / D e`, positivity and coprimality -/

lemma Q_eq_N_div_D (e : ℕ) : Q e = (N e : ℚ) / (D e : ℚ) := by
  rw [Q, N, D, Finset.prod_div_distrib]
  congr 1
  · rw [Nat.cast_prod]
    apply Finset.prod_congr rfl
    intro u hu
    have hu' : u ∈ (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun u => ¬ 3 ∣ u) := hu
    have huK : u ≤ 2 * 3 ^ e := (Finset.mem_Ioc.mp (Finset.mem_filter.mp hu').1).2
    have hle : u ≤ 3 ^ (e + 1) := by
      have h : 3 ^ (e + 1) = 3 * 3 ^ e := pow_three_succ e
      omega
    exact (Nat.cast_sub (R := ℚ) hle).symm
  · rw [Nat.cast_prod]

lemma D_pos (e : ℕ) : 0 < D e := by
  rw [D]
  apply Finset.prod_pos
  intro u hu
  have hu' : u ∈ (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun u => ¬ 3 ∣ u) := hu
  exact (Finset.mem_Ioc.mp (Finset.mem_filter.mp hu').1).1

lemma D_coprime_81 (e : ℕ) : Nat.Coprime (D e) 81 := by
  have h81 : (81 : ℕ) = 3 ^ 4 := by norm_num
  rw [h81, D]
  apply Nat.Coprime.prod_left
  intro u hu
  have hnot : ¬ 3 ∣ u := by
    have hu' : u ∈ (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun u => ¬ 3 ∣ u) := hu
    exact (Finset.mem_filter.mp hu').2
  exact (by norm_num : Nat.Prime 3).coprime_pow_of_not_dvd hnot

/-- Every `U e` with `e ≥ 1` has even cardinality. -/
lemma U_card_even (e : ℕ) (he : 1 ≤ e) : Even (U e).card := by
  have hpow := pow_three_eq e he
  have hIoc : (Finset.Ioc 0 (2 * 3 ^ e)).card = 2 * 3 ^ e := by simp
  have hdiv := Nat.Ioc_filter_dvd_card_eq_div (2 * 3 ^ e) 3
  have hsum := Finset.card_filter_add_card_filter_not
      (s := Finset.Ioc 0 (2 * 3 ^ e)) (p := fun u => 3 ∣ u)
  have hdiv' : 2 * 3 ^ e / 3 = 2 * 3 ^ (e - 1) := by
    rw [hpow]
    have h : 2 * (3 * 3 ^ (e - 1)) = 3 * (2 * 3 ^ (e - 1)) := by ring
    rw [h]
    omega
  have hUcard : (U e).card = 4 * 3 ^ (e - 1) := by
    have h := hsum
    rw [hIoc, hdiv, hdiv'] at h
    have h2 : 2 * 3 ^ e = 6 * 3 ^ (e - 1) := by rw [hpow]; ring
    change 2 * 3 ^ (e - 1) + (U e).card = 2 * 3 ^ e at h
    omega
  rw [hUcard]
  exact ⟨2 * 3 ^ (e - 1), by ring⟩

/-! ## Part 4: the congruence `N e ≡ D e (mod 81)` -/

/-- Explicit set `U 2`. -/
lemma U_two : U 2 = {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17} := by
  ext u
  simp only [U, Finset.mem_filter, Finset.mem_Ioc, Finset.mem_insert,
    Finset.mem_singleton]
  omega

lemma N_two : N 2 = 680581982080000 := by
  rw [N, U_two]
  norm_num

lemma D_two : D 2 = 12197785600 := by
  rw [D, U_two]
  norm_num

lemma ND_modEq_two : N 2 ≡ D 2 [MOD 81] := by
  rw [N_two, D_two, Nat.ModEq]

lemma ND_modEq (e : ℕ) (he : 2 ≤ e) : N e ≡ D e [MOD 81] := by
  by_cases h2 : e = 2
  · subst h2
    exact ND_modEq_two
  · have he3 : 3 ≤ e := by omega
    rw [← ZMod.natCast_eq_natCast_iff]
    have hNcast : ((N e : ℕ) : ZMod 81) = ∏ u ∈ U e, (-(u : ZMod 81)) := by
      rw [N]
      push_cast
      apply Finset.prod_congr rfl
      intro u hu
      have hu' : u ∈ (Finset.Ioc 0 (2 * 3 ^ e)).filter (fun u => ¬ 3 ∣ u) := hu
      have huK : u ≤ 2 * 3 ^ e := (Finset.mem_Ioc.mp (Finset.mem_filter.mp hu').1).2
      have hle : u ≤ 3 ^ (e + 1) := by
        have h : 3 ^ (e + 1) = 3 * 3 ^ e := pow_three_succ e
        omega
      rw [Nat.cast_sub hle]
      have hzero : ((3 ^ (e + 1) : ℕ) : ZMod 81) = 0 := by
        rw [ZMod.natCast_eq_zero_iff]
        have h81 : (81 : ℕ) = 3 ^ 4 := by norm_num
        rw [h81]
        exact pow_dvd_pow 3 (by omega : 4 ≤ e + 1)
      rw [hzero, zero_sub]
    rw [hNcast, Finset.prod_neg]
    have hcard : Even (U e).card := U_card_even e (by omega)
    rw [hcard.neg_one_pow, one_mul]
    rw [D]
    push_cast
    rfl

/-! ## Part 5: `A e = C(3^{e+1}-1, 3^e-1)` and its congruence modulo 81 -/

/-- `A e = C(3^{e+1}-1, 3^e-1)`. -/
def A (e : ℕ) : ℕ := Nat.choose (3 ^ (e + 1) - 1) (3 ^ e - 1)

/-- The key step: `A e` is a unit-factor multiple of `A (e-1)` modulo 81. -/
lemma A_step (e : ℕ) (he : 2 ≤ e) : A e ≡ A (e - 1) [MOD 81] := by
  have he1 : 1 ≤ e := by omega
  set C1 := Nat.choose (3 ^ (e + 1) - 1) (2 * 3 ^ e) with hC1def
  set C2 := Nat.choose (3 ^ e - 1) (2 * 3 ^ (e - 1)) with hC2def
  have hrec := splitting e he1
  have hQeq := Q_eq_N_div_D e
  have hDposQ : (0 : ℚ) < (D e : ℚ) := by exact_mod_cast D_pos e
  have hDq : (D e : ℚ) ≠ 0 := ne_of_gt hDposQ
  have hmulQ : (C1 : ℚ) * (D e : ℚ) = (N e : ℚ) * (C2 : ℚ) := by
    rw [hC1def, hC2def, hrec, hQeq]
    field_simp [hDq]
  have hint : C1 * D e = N e * C2 := by
    have hcast : ((C1 * D e : ℕ) : ℚ) = ((N e * C2 : ℕ) : ℚ) := by
      push_cast
      exact hmulQ
    exact_mod_cast hcast
  have hC1A : C1 = A e := by
    rw [hC1def]
    unfold A
    have hpow : 3 ^ (e + 1) = 3 * 3 ^ e := pow_three_succ e
    have hpos : 1 ≤ 3 ^ e := one_le_pow_three e
    have hk : 3 ^ e - 1 ≤ 3 ^ (e + 1) - 1 := by omega
    have hn : 3 ^ (e + 1) - 1 - (3 ^ e - 1) = 2 * 3 ^ e := by omega
    have hsym := Nat.choose_symm (n := 3 ^ (e + 1) - 1) (k := 3 ^ e - 1) hk
    rw [hn] at hsym
    exact hsym
  have hC2A : C2 = A (e - 1) := by
    rw [hC2def]
    unfold A
    have he' : (e - 1) + 1 = e := by omega
    rw [he']
    have hpow : 3 ^ e = 3 * 3 ^ (e - 1) := pow_three_eq e he1
    have hpos : 1 ≤ 3 ^ (e - 1) := one_le_pow_three (e - 1)
    have hk : 3 ^ (e - 1) - 1 ≤ 3 ^ e - 1 := by omega
    have hn : 3 ^ e - 1 - (3 ^ (e - 1) - 1) = 2 * 3 ^ (e - 1) := by omega
    have hsym := Nat.choose_symm (n := 3 ^ e - 1) (k := 3 ^ (e - 1) - 1) hk
    rw [hn] at hsym
    exact hsym
  have hint' : A e * D e = N e * A (e - 1) := by
    rw [← hC1A, ← hC2A]
    exact hint
  have hND := ND_modEq e he
  have hmul : A e * D e ≡ A (e - 1) * D e [MOD 81] := by
    rw [hint']
    have h := hND.mul_right (A (e - 1))
    simpa [mul_comm] using h
  have hcop : (81).gcd (D e) = 1 := by
    rw [Nat.gcd_comm]
    exact D_coprime_81 e
  exact Nat.ModEq.cancel_right_of_coprime hcop hmul

lemma A_modEq (e : ℕ) (he : 1 ≤ e) : A e ≡ 28 [MOD 81] := by
  induction e with
  | zero => omega
  | succ e ih =>
      rcases e with _ | e
      · have hA1 : A 1 = 28 := by unfold A; decide
        rw [hA1]
      · exact (A_step (e + 2) (by omega)).trans (ih (by omega))

/-! ## Part 6: the pure power of three branch -/

/-- Main theorem: for `e ≥ 2`, `(3^e)^3` does not divide `C(3·3^e, 3^e) - 3`. -/
theorem three_pow_three_not_dvd (e : ℕ) (he : 2 ≤ e) :
    ¬ (3 ^ e) ^ 3 ∣ Nat.choose (3 * 3 ^ e) (3 ^ e) - 3 := by
  intro hdvd
  have hA := A_modEq e (by omega)
  have hAmod : A e % 81 = 28 := hA
  have hcore := Nat.choose_mul_right (m := 3) (n := 3 ^ e) (by positivity : 3 ^ e ≠ 0)
  have h3pow : 3 * 3 ^ e = 3 ^ (e + 1) := by rw [pow_three_succ]
  have hAdef : A e = (3 * 3 ^ e - 1).choose (3 ^ e - 1) := by
    rw [h3pow]
    rfl
  have hC : Nat.choose (3 * 3 ^ e) (3 ^ e) = 3 * A e := by
    rw [hcore, ← hAdef]
  set q := A e / 81 with hqdef
  have hAeq : A e = 81 * q + 28 := by
    have h := Nat.div_add_mod (A e) 81
    rw [hAmod] at h
    omega
  have hCeq : Nat.choose (3 * 3 ^ e) (3 ^ e) = 243 * q + 84 := by
    rw [hC, hAeq]
    ring
  have hsub : Nat.choose (3 * 3 ^ e) (3 ^ e) - 3 = 243 * q + 81 := by omega
  have hmod243 : (Nat.choose (3 * 3 ^ e) (3 ^ e) - 3) % 243 = 81 := by
    rw [hsub, show 243 * q + 81 = 81 + 243 * q by ring, Nat.add_mul_mod_self_left]
  have h243dvd : 243 ∣ (3 ^ e) ^ 3 := by
    have hpow : (3 ^ e) ^ 3 = 3 ^ (3 * e) := by
      rw [← pow_mul]
      congr 1
      omega
    rw [hpow]
    have h := pow_dvd_pow 3 (by omega : 5 ≤ 3 * e)
    simpa using h
  have h243 : 243 ∣ Nat.choose (3 * 3 ^ e) (3 ^ e) - 3 := dvd_trans h243dvd hdvd
  have h0 : (Nat.choose (3 * 3 ^ e) (3 ^ e) - 3) % 243 = 0 := Nat.mod_eq_zero_of_dvd h243
  omega

/-- The same statement in `Nat.ModEq` form. -/
theorem not_modEq_choose_three_pow_three (e : ℕ) (he : 2 ≤ e) :
    ¬ Nat.ModEq ((3 ^ e) ^ 3) (Nat.choose (3 * 3 ^ e) (3 ^ e)) 3 := by
  intro h
  have hCge : 3 ≤ Nat.choose (3 * 3 ^ e) (3 ^ e) := by
    have h := Nat.choose_mul_right (m := 3) (n := 3 ^ e) (by positivity : 3 ^ e ≠ 0)
    rw [h]
    have hpos : 1 ≤ (3 * 3 ^ e - 1).choose (3 ^ e - 1) := by
      apply Nat.choose_pos
      have h3 : 1 ≤ 3 ^ e := one_le_pow_three e
      omega
    omega
  have hdvd : (3 ^ e) ^ 3 ∣ Nat.choose (3 * 3 ^ e) (3 ^ e) - 3 :=
    (Nat.modEq_iff_dvd' hCge).mp h.symm
  exact three_pow_three_not_dvd e he hdvd

end LeanPureThree

#print axioms LeanPureThree.three_pow_three_not_dvd
#print axioms LeanPureThree.not_modEq_choose_three_pow_three
