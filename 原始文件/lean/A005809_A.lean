import Mathlib.NumberTheory.Bernoulli
import Mathlib.NumberTheory.Harmonic.Int
import Mathlib.Tactic

/-!
# A005809: the prime case at precisions four and five

See th-wolstenholme_REPORT.md, §§3.2–3.3. We evaluate a triangular sum by
Faulhaber's formula, reflect the binomial product, then lift its correction
term to precision four. For precision five we use Newton's identities.
-/

namespace A005809

lemma nz {p : ℕ} {n : ℕ} (h : 0 < n) (hlt : n < p) :
    (n : ZMod p) ≠ 0 :=
  mt (ZMod.natCast_eq_zero_iff _ _).mp (Nat.not_dvd_of_pos_of_lt h hlt)

noncomputable abbrev integralAt (p : ℕ) [Fact p.Prime] : Subring ℚ :=
  (Rat.padicValuation p).integer

lemma integral_iff {p : ℕ} [Fact p.Prime] {x : ℚ} :
    x ∈ integralAt p ↔ (x.den : ZMod p) ≠ 0 := by
  rw [Ne, ZMod.natCast_eq_zero_iff]
  exact Rat.padicValuation_le_one_iff

lemma bernoulli_den {p : ℕ} [Fact p.Prime] {n : ℕ} (hn : n + 1 < p) :
    ¬p ∣ (bernoulli n).den := by
  rw [← ZMod.natCast_eq_zero_iff, ← ne_eq, ← integral_iff]
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    by_cases h0 : n = 0
    · simp [h0]
    have e := sum_bernoulli (n + 1)
    rw [Finset.sum_range_succ, Nat.choose_succ_self_right, ite_eq_right (by omega)] at e
    have key : bernoulli n = - (∑ i ∈ Finset.range n, ((n+1).choose i : ℚ) * bernoulli i) *
        ((↑(n + 1) : ℚ))⁻¹ := by
      rw [← div_eq_mul_inv, eq_div_iff (by positivity), mul_comm]
      exact eq_neg_of_add_eq_zero_left (by rw [add_comm]; exact e)
    rw [key]
    refine Subring.mul_mem _ (Subring.neg_mem _ (Subring.sum_mem _ fun i hi => ?_)) ?_
    · exact Subring.mul_mem _ (natCast_mem _ _)
        (ih i (Finset.mem_range.mp hi) (by have := Finset.mem_range.mp hi; omega))
    · rw [integral_iff]
      rw [Rat.den_inv, ite_eq_right (by positivity), Rat.num_natCast, Int.natAbs_natCast]
      exact nz (by omega) hn

lemma reduceSum {p : ℕ} [Fact p.Prime] (s : Finset ℕ) (f : ℕ → ℚ)
    (h : ∀ i ∈ s, f i ∈ integralAt p) :
    ((∑ i ∈ s, f i : ℚ) : ZMod p) = ∑ i ∈ s, (f i : ZMod p) := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih =>
    simp only [Finset.forall_mem_insert] at h
    rw [Finset.sum_insert ha, Finset.sum_insert ha,
      Rat.cast_add_of_ne_zero (integral_iff.mp h.1)
        (integral_iff.mp (Subring.sum_mem _ h.2)), ih h.2]

lemma faulhaber {p : ℕ} [Fact p.Prime] (j n : ℕ) (hn : n+1 < p) :
    (∑ i ∈ Finset.range j, (i : ZMod p)^n) * ↑(n+1) =
    ∑ k ∈ Finset.range (n+1), (bernoulli k : ZMod p) * ↑((n+1).choose k) *
      (j : ZMod p)^(n+1-k) := by
  have eq : (∑ i ∈ Finset.range j, ((i^n : ℕ) : ℚ)) * ↑(n+1) =
      ∑ k ∈ Finset.range (n+1), bernoulli k * ↑((n+1).choose k * j^(n+1-k)) := by
    simp only [Nat.cast_pow, Nat.cast_add, Nat.cast_one, sum_range_pow,
      Finset.sum_mul, Nat.cast_mul]
    apply Finset.sum_congr rfl
    intro k _
    rw [div_mul_cancel₀ _ (by positivity), mul_assoc]
  have red := congrArg (fun x : ℚ => (x : ZMod p)) eq
  have hb (k) (hk : k ∈ Finset.range (n+1)) : ((bernoulli k).den : ZMod p) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]
    exact bernoulli_den (by have := Finset.mem_range.mp hk; omega)

  rw [Rat.cast_mul_of_ne_zero (integral_iff.mp (Subring.sum_mem _ fun _ _ =>
    natCast_mem _ _)) (by simp), reduceSum _ _ (fun _ _ => natCast_mem _ _),
    reduceSum _ _ (fun k hk => Subring.mul_mem _
      (integral_iff.mpr (hb k hk)) (natCast_mem _ _))] at red
  simp only [Rat.cast_natCast] at red
  simp only [Nat.cast_pow] at red
  rw [red]
  apply Finset.sum_congr rfl
  intro k hk
  rw [Rat.cast_mul_of_ne_zero (hb k hk)
      (by rw [Rat.den_natCast, Nat.cast_one]; exact one_ne_zero),
    Rat.cast_natCast, Nat.cast_mul, Nat.cast_pow, mul_assoc]

lemma powerSum {p : ℕ} [Fact p.Prime] (l : ℕ) :
    (∑ v ∈ Finset.Ico 1 p, (v : ZMod p)^l) =
    if p-1 ∣ l then -1 else 0 := by
  have e := FiniteField.sum_pow_units (ZMod p) l
  rw [ZMod.card] at e
  rw [← e]
  refine Finset.sum_bij' (fun i hi => Units.mk0 (i : ZMod p)
    (nz (Finset.mem_Ico.mp hi).1 (Finset.mem_Ico.mp hi).2))
    (fun a _ => (a : ZMod p).val)
    (fun _ _ => Finset.mem_univ _) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro a _
    exact Finset.mem_Ico.mpr ⟨Nat.pos_of_ne_zero ((ZMod.val_ne_zero _).mpr a.ne_zero), ZMod.val_lt _⟩
  · intro i hi
    exact ZMod.val_cast_of_lt (Finset.mem_Ico.mp hi).2
  · intro a _
    exact Units.ext (ZMod.natCast_zmod_val _)

lemma coeff {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) :
    ((p-1).choose (p-3) : ZMod p) = 1 := by
  rw [Nat.choose_symm_of_eq_add (by omega : p-1 = p-3+2)]
  have e := Nat.add_one_mul_choose_eq (p-2) 1
  rw [Nat.choose_one_right, show p-2+1 = p-1 by omega] at e
  have e' := congrArg (Nat.cast : ℕ → ZMod p) e
  have n2 : (2 : ZMod p) ≠ 0 := by
    simpa using nz (by decide : 0 < 2) (by omega : 2 < p)
  apply mul_right_cancel₀ n2
  norm_num [Nat.cast_sub (by omega : 1 ≤ p), Nat.cast_sub (by omega : 2 ≤ p)] at e'
  linear_combination -e'

noncomputable def mixed {R : Type*} [CommRing R] (n : ℕ) (f : ℕ → R) : R :=
  ∑ j ∈ Finset.Ico 1 n, (∑ i ∈ Finset.Ico 1 j, f i) * f j ^ 2

lemma fermat {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) (i : ℕ)
    (hi : i ∈ Finset.Ico 1 p) :
    (i : ZMod p)⁻¹ = (i : ZMod p)^(p-2) ∧
      ((i : ZMod p)⁻¹)^2 = (i : ZMod p)^(p-3) := by
  have ne := nz (Finset.mem_Ico.mp hi).1 (Finset.mem_Ico.mp hi).2
  have e := ZMod.pow_card_sub_one_eq_one ne
  constructor
  · apply mul_right_cancel₀ ne
    rw [inv_mul_cancel₀ ne, ← pow_succ, show p-2+1=p-1 by omega, e]
  · apply mul_right_cancel₀ (pow_ne_zero 2 ne)
    rw [← mul_pow, inv_mul_cancel₀ ne, one_pow, ← pow_add,
      show p-3+2=p-1 by omega, e]

theorem mixed_bernoulli {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) :
    mixed p (fun i => (i : ZMod p)⁻¹) = (bernoulli (p-3) : ZMod p) := by
  have hp1 : (↑(p-1) : ZMod p) = -1 := by simp [Nat.cast_sub (by omega : 1 ≤ p)]
  apply mul_right_cancel₀ (nz (by omega : 0 < p-1) (by omega : p-1 < p))
  unfold mixed
  rw [Finset.sum_mul]
  let c := fun k => (bernoulli k : ZMod p) * ↑((p-1).choose k)
  calc
    _ = ∑ j ∈ Finset.Ico 1 p, ∑ k ∈ Finset.range (p-1),
          c k * (j : ZMod p)^((p-1-k)+(p-3)) := by
      apply Finset.sum_congr rfl
      intro j hj
      have hj' := Finset.mem_Ico.mp hj
      have e : (∑ i ∈ Finset.Ico 1 j, (i : ZMod p)⁻¹) =
          ∑ i ∈ Finset.range j, (i : ZMod p)^(p-2) := by
        trans ∑ i ∈ Finset.Ico 1 j, (i : ZMod p)^(p-2)
        · exact Finset.sum_congr rfl fun i hi => (fermat h i (Finset.mem_Ico.mpr
            ⟨(Finset.mem_Ico.mp hi).1, lt_trans (Finset.mem_Ico.mp hi).2 hj'.2⟩)).1
        · rw [Finset.sum_Ico_eq_sub _ hj'.1]
          simp [zero_pow (by omega : p-2 ≠ 0)]
      have fa := faulhaber (p := p) j (p-2) (by omega)
      rw [show p-2+1=p-1 by omega] at fa
      rw [e, (fermat h j hj).2, mul_right_comm, fa, Finset.sum_mul]
      simp only [c, pow_add, mul_assoc]
    _ = _ := by
      rw [Finset.sum_comm]
      simp_rw [← Finset.mul_sum, powerSum]
      rw [Finset.sum_eq_single_of_mem (p-3) (Finset.mem_range.mpr (by omega))]
      · simp [c, coeff h, hp1, show p-1-(p-3)+(p-3)=p-1 by omega]
      · intro i hi hne
        have hi' := Finset.mem_range.mp hi
        have nd : ¬ p-1 ∣ p-1-i+(p-3) := by
          intro hd
          have lo := Nat.le_of_dvd (by omega) hd
          have hd' := Nat.dvd_sub hd (dvd_refl (p-1))
          have lo' := Nat.le_of_dvd (by omega) hd'
          omega
        simp [nd]

/-! ## Finite products and reflection -/

def first {R : Type*} [CommRing R] (f : ℕ → R) (n : ℕ) :=
  ∑ i ∈ Finset.Ico 1 n, f i
def second {R : Type*} [CommRing R] (f : ℕ → R) (n : ℕ) :=
  ∑ j ∈ Finset.Ico 1 n, first f j * f j
def third {R : Type*} [CommRing R] (f : ℕ → R) (n : ℕ) :=
  ∑ k ∈ Finset.Ico 1 n, second f k * f k
def fourth {R : Type*} [CommRing R] (f : ℕ → R) (n : ℕ) :=
  ∑ i ∈ Finset.Ico 1 n, third f i * f i

lemma expand5 {R : Type*} [CommRing R] (f : ℕ → R) (t : R) (ht : t^5 = 0)
    {n : ℕ} (hn : 1 ≤ n) :
    ∏ i ∈ Finset.Ico 1 n, (1 + t * f i) =
      1 + t * first f n + t^2 * second f n +
      t^3 * third f n + t^4 * fourth f n := by
  induction n, hn using Nat.le_induction with
  | base => simp [first, second, third, fourth]
  | succ n hn ih =>
    rw [Finset.prod_Ico_succ_top hn, ih]
    have h1 : first f (n+1) = first f n + f n :=
      Finset.sum_Ico_succ_top hn _
    have h2 : second f (n+1) = second f n + first f n * f n :=
      Finset.sum_Ico_succ_top hn _
    have h3 : third f (n+1) = third f n + second f n * f n :=
      Finset.sum_Ico_succ_top hn _
    have h4 : fourth f (n+1) = fourth f n + third f n * f n :=
      Finset.sum_Ico_succ_top hn _
    rw [h1,h2,h3,h4]
    linear_combination fourth f n * f n * ht

noncomputable def recip (d p i : ℕ) : ZMod (p^d) :=
  (i : ZMod (p^d))⁻¹

lemma unitOfSmall {p : ℕ} [Fact p.Prime] (d : ℕ) {i : ℕ}
    (hi : i ∈ Finset.Ico 1 p) : IsUnit (i : ZMod (p^d)) := by
  rw [ZMod.isUnit_iff_coprime]
  exact Fact.out (p := p.Prime).coprime_pow_of_not_dvd
    (Nat.not_dvd_of_pos_of_lt (Finset.mem_Ico.mp hi).1 (Finset.mem_Ico.mp hi).2)

lemma cancelRecip {p : ℕ} [Fact p.Prime] (d : ℕ) {i : ℕ}
    (hi : i ∈ Finset.Ico 1 p) :
    (i : ZMod (p^d)) * recip d p i = 1 :=
  ZMod.mul_inv_of_unit _ (unitOfSmall d hi)

noncomputable def F (d p : ℕ) (t : ZMod (p^d)) :=
  ∏ i ∈ Finset.Ico 1 p, (1 + t * recip d p i)

lemma clear {p : ℕ} [Fact p.Prime] (d : ℕ) (t : ZMod (p^d)) :
    F d p t =
      (∏ i ∈ Finset.Ico 1 p, ((i : ZMod (p^d)) + t)) *
      ∏ i ∈ Finset.Ico 1 p, recip d p i := by
  rw [← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl fun i hi => by
    rw [add_mul, cancelRecip d hi]

lemma reflect {p : ℕ} [Fact p.Prime] (d : ℕ) (h : 5 ≤ p) (t : ZMod (p^d)) :
    F d p (-(p : ZMod (p^d)) - t) = F d p t := by
  rw [clear d, clear d]
  congr 1
  have even : Even (p-1) := by
    obtain ⟨k,hk⟩ := Fact.out (p := p.Prime).odd_of_ne_two (by omega)
    exact ⟨k, by omega⟩
  calc
    _ = ∏ i ∈ Finset.Ico 1 p, (-1 : ZMod (p^d)) *
          (↑(p-i) + t) := by
      apply Finset.prod_congr rfl
      intro i hi
      rw [Nat.cast_sub (Finset.mem_Ico.mp hi).2.le]
      ring
    _ = _ := by
      rw [Finset.prod_mul_distrib, Finset.prod_const, Nat.card_Ico, even.neg_one_pow, one_mul]
      simpa using Finset.prod_Ico_reflect (fun i => (i : ZMod (p^d)) + t) 1
        (by omega : p ≤ p+1)

lemma choose_prod {p : ℕ} [Fact p.Prime] (d : ℕ) (a : ℕ) :
    F d p ↑a = (↑((a + (p-1)).choose (p-1)) : ZMod (p^d)) := by
  have prodEq : (∏ i ∈ Finset.Ico 1 p, (i + a)) =
      (a + (p-1)).choose (p-1) * ∏ i ∈ Finset.Ico 1 p, i := by
    rw [Finset.prod_Ico_eq_prod_range, Finset.prod_Ico_eq_prod_range, mul_comm]
    simp only [show ∀ i : ℕ, i+1+a = a+1+i by intros; omega, Nat.add_comm 1]
    simp only [← Nat.factorial_eq_prod_range_add_one, ← Nat.ascFactorial_eq_prod_range,
      Nat.ascFactorial_eq_factorial_mul_choose]
  rw [clear d]
  have e := congrArg (Nat.cast : ℕ → ZMod (p^d)) prodEq
  simp only [Nat.cast_prod, Nat.cast_add, Nat.cast_mul] at e
  rw [e, mul_assoc, ← Finset.prod_mul_distrib,
    Finset.prod_eq_one (fun i hi => cancelRecip d hi), mul_one]

lemma chooseThree {p : ℕ} [Fact p.Prime] (d : ℕ) (h : 5 ≤ p) :
    ((3*p).choose p : ZMod (p^d)) = 3 * F d p (2 * (p : ZMod (p^d))) := by
  have eq : (3*p).choose p = 3 * (2*p + (p-1)).choose (p-1) := by
    have e := Nat.add_one_mul_choose_eq (2*p+(p-1)) (p-1)
    rw [show 2*p+(p-1)+1=3*p by omega, show p-1+1=p by omega] at e
    apply Nat.mul_right_cancel (Fact.out (p := p.Prime)).pos
    rw [← e]
    ring
  rw [eq, Nat.cast_mul, Nat.cast_ofNat, ← choose_prod d, Nat.cast_mul, Nat.cast_ofNat]

lemma nil {p : ℕ} :
    (p : ZMod (p^4))^4 = 0 := by
  rw [← Nat.cast_pow, ZMod.natCast_self]

lemma triangleSwap {p : ℕ} {S : Type*} [AddCommMonoid S] (g : ℕ → ℕ → S) :
    (∑ j ∈ Finset.Ico 1 p, ∑ i ∈ Finset.Ico 1 j, g i (j-i)) =
    ∑ j ∈ Finset.Ico 1 p, ∑ i ∈ Finset.Ico 1 j, g i (p-j) := by
  rw [Finset.sum_sigma', Finset.sum_sigma']
  let swap := fun x : (Σ _ : ℕ, ℕ) => (⟨p-x.1+x.2, x.2⟩ : Σ _ : ℕ, ℕ)
  let s := (Finset.Ico 1 p).sigma (fun j => Finset.Ico 1 j)
  have mem (x) (hx : x ∈ s) : swap x ∈ s := by
    simp only [swap, s, Finset.mem_sigma, Finset.mem_Ico] at *
    omega
  have invol (x) (hx : x ∈ s) : swap (swap x) = x := by
    rcases x with ⟨j,i⟩
    simp only [swap, s, Finset.mem_sigma, Finset.mem_Ico] at *
    exact congrArg (fun k => Sigma.mk (β := fun _ : ℕ => ℕ) k i) (by omega)
  refine Finset.sum_bij' (fun x _ => swap x) (fun x _ => swap x) mem mem invol invol ?_
  intro x hx
  simp only [swap, Finset.mem_sigma, Finset.mem_Ico] at *
  congr 1
  omega

lemma triangle {p : ℕ} [Fact p.Prime] :
    (∑ j ∈ Finset.Ico 1 p, ∑ i ∈ Finset.Ico 1 j,
        recip 4 p i * recip 4 p (p-j)) =
      2 * second (recip 4 p) p := by
  rw [← triangleSwap (fun i j => recip 4 p i * recip 4 p j)]
  unfold second first
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have hj' := Finset.mem_Ico.mp hj
  have mirror : (∑ i ∈ Finset.Ico 1 j, recip 4 p (j-i)) =
      ∑ i ∈ Finset.Ico 1 j, recip 4 p i := by
    simpa using Finset.sum_Ico_reflect (recip 4 p) 1 (by omega : j ≤ j+1)
  calc
    _ = ∑ i ∈ Finset.Ico 1 j,
          (recip 4 p i + recip 4 p (j-i)) * recip 4 p j := by
      apply Finset.sum_congr rfl
      intro i hi
      have hi' := Finset.mem_Ico.mp hi
      have ei := cancelRecip 4
        (Finset.mem_Ico.mpr (by omega) : i ∈ Finset.Ico 1 p)
      have ed := cancelRecip 4
        (Finset.mem_Ico.mpr (by omega) : j-i ∈ Finset.Ico 1 p)
      rw [Nat.cast_sub hi'.2.le] at ed
      apply (unitOfSmall 4 hj).mul_left_cancel
      linear_combination recip 4 p i * ed +
        recip 4 p (j-i) * ei -
        (recip 4 p i + recip 4 p (j-i)) * cancelRecip 4 hj
    _ = _ := by
      rw [← Finset.sum_mul, Finset.sum_add_distrib, mirror]; ring

lemma triangle_mod {p : ℕ} [Fact p.Prime] :
    3 * (p : ZMod (p^4))^2 * second (recip 4 p) p =
      -(p : ZMod (p^4))^3 * mixed p (recip 4 p) := by
  have complement (j) (hj : j ∈ Finset.Ico 1 p) :
      (p : ZMod (p^4))^2 * recip 4 p (p-j) =
        - (p : ZMod (p^4))^2 * recip 4 p j -
          (p : ZMod (p^4))^3 * recip 4 p j ^ 2 := by
    have hj' := Finset.mem_Ico.mp hj
    have h := (Finset.mem_Ico.mpr (by omega) : p-j ∈ Finset.Ico 1 p)
    apply (unitOfSmall 4 h).mul_left_cancel
    have e := cancelRecip 4 h
    rw [Nat.cast_sub hj'.2.le] at e ⊢
    linear_combination (p : ZMod (p^4))^2 * e -
      ((p : ZMod (p^4))^2 + (p : ZMod (p^4))^3 * recip 4 p j) *
        cancelRecip 4 hj +
      recip 4 p j ^ 2 * nil (p := p)
  have eq : (p : ZMod (p^4))^2 * (2 * second (recip 4 p) p) =
      -(p : ZMod (p^4))^2 * second (recip 4 p) p -
        (p : ZMod (p^4))^3 * mixed p (recip 4 p) := by
    rw [← triangle]
    unfold second first mixed
    rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    rw [← Finset.sum_mul]
    linear_combination (∑ i ∈ Finset.Ico 1 j, recip 4 p i) * complement j hj
  linear_combination eq

lemma expansion {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) :
    F 4 p (2 * (p : ZMod (p^4))) =
        1 + 6 * (p : ZMod (p^4))^2 * second (recip 4 p) p ∧
    F 4 p (p : ZMod (p^4)) =
        1 + 2 * (p : ZMod (p^4))^2 * second (recip 4 p) p := by
  have a := reflect 4 h 0
  have b := reflect 4 h (p : ZMod (p^4))
  have exp (k : ZMod (p^4)) :
      F 4 p (k * (p : ZMod (p^4))) =
        1 + (k * (p : ZMod (p^4))) * first (recip 4 p) p +
        (k * (p : ZMod (p^4)))^2 * second (recip 4 p) p +
        (k * (p : ZMod (p^4)))^3 * third (recip 4 p) p := by
    have z : (k * (p : ZMod (p^4)))^4 = 0 := by
      rw [mul_pow, nil, mul_zero]
    unfold F
    rw [expand5 _ _ (by rw [pow_succ _ 4, z, zero_mul]) (by omega),
      z, zero_mul, add_zero]
  have ep := exp 1
  rw [one_mul] at ep
  rw [sub_zero, show -(p : ZMod (p^4)) = -1 * (p : ZMod (p^4)) by ring, exp,
    show F 4 p 0 = 1 by simp [F]] at a
  rw [show -(p : ZMod (p^4)) - (p : ZMod (p^4)) = -2 * (p : ZMod (p^4)) by ring,
    exp, ep] at b
  have e : 6 * (p : ZMod (p^4))^3 * third (recip 4 p) p = 0 := by
    linear_combination 3 * a - b
  constructor
  · rw [exp]
    linear_combination -2 * a + e
  · rw [ep]
    linear_combination -a

/-! ## Lifting the correction term -/

noncomputable def red (k p : ℕ) : ZMod (p^(k+1)) →+* ZMod p :=
  ZMod.castHom (dvd_pow_self p (by omega : k+1 ≠ 0)) _

lemma scaled_zero {p : ℕ} [Fact p.Prime] (k : ℕ) (x : ZMod (p^(k+1))) :
    (p : ZMod (p^(k+1)))^k * x = 0 ↔ red k p x = 0 := by
  obtain ⟨a, rfl⟩ : ∃ a : ℕ, (a : ZMod (p^(k+1))) = x :=
    ⟨x.val, ZMod.natCast_zmod_val x⟩
  rw [map_natCast, ← Nat.cast_pow, ← Nat.cast_mul, ZMod.natCast_eq_zero_iff,
    ZMod.natCast_eq_zero_iff, show p^(k+1) = p^k*p by rw [pow_succ],
    Nat.mul_dvd_mul_iff_left (pow_pos (Fact.out (p := p.Prime)).pos k)]

lemma redRecip {p : ℕ} [Fact p.Prime] (k : ℕ) {i : ℕ}
    (hi : i ∈ Finset.Ico 1 p) :
    red k p (recip (k+1) p i) = (i : ZMod p)⁻¹ := by
  have e := congrArg (red k p) (cancelRecip (k+1) hi)
  rw [map_mul, map_natCast, map_one] at e
  apply mul_left_cancel₀ (nz (Finset.mem_Ico.mp hi).1 (Finset.mem_Ico.mp hi).2)
  rw [e, mul_inv_cancel₀ (nz (Finset.mem_Ico.mp hi).1 (Finset.mem_Ico.mp hi).2)]

lemma redMixed {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) :
    red 3 p (mixed p (recip 4 p)) =
      (bernoulli (p-3) : ZMod p) := by
  rw [← mixed_bernoulli h]
  unfold mixed
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro j hj
  rw [map_mul, map_pow, redRecip 3 hj, map_sum]
  congr 1
  exact Finset.sum_congr rfl fun i hi => redRecip 3 (Finset.mem_Ico.mpr
    ⟨(Finset.mem_Ico.mp hi).1, lt_trans (Finset.mem_Ico.mp hi).2 (Finset.mem_Ico.mp hj).2⟩)

lemma den_unit {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) :
    IsUnit ((bernoulli (p-3)).den : ZMod (p^4)) :=
  (ZMod.isUnit_iff_coprime _ _).mpr
    ((Fact.out (p := p.Prime)).coprime_pow_of_not_dvd
      (bernoulli_den (by omega)))

noncomputable def B (p : ℕ) : ZMod (p^4) :=
  ((bernoulli (p-3)).num : ZMod (p^4)) * ((bernoulli (p-3)).den : ZMod (p^4))⁻¹

lemma redB {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) :
    red 3 p (B p) = (bernoulli (p-3) : ZMod p) := by
  have hd : ((bernoulli (p-3)).den : ZMod p) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]
    exact bernoulli_den (by omega)
  have e := congrArg (red 3 p)
    (ZMod.mul_inv_of_unit _ (den_unit h))
  rw [map_mul, map_natCast, map_one] at e
  rw [B, map_mul, map_intCast, Rat.cast_def, div_eq_mul_inv]
  congr 1
  apply mul_left_cancel₀ hd
  rw [e, mul_inv_cancel₀ hd]

lemma mixed_scale_eq {p : ℕ} [Fact p.Prime] (h : 5 ≤ p) :
    (p : ZMod (p^4))^3 * mixed p (recip 4 p) =
      (p : ZMod (p^4))^3 * B p := by
  rw [← sub_eq_zero, ← mul_sub, scaled_zero 3]
  rw [map_sub, redMixed h, redB h, sub_self]

end A005809

open A005809 in
/-- OEIS A005809 / P11704, Theorem A(1). The Bernoulli denominator is a unit. -/
theorem a005809_A (p : ℕ) [Fact p.Prime] (h : 5 ≤ p) :
    IsUnit ((bernoulli (p-3)).den : ZMod (p^4)) ∧
    ((3*p).choose p : ZMod (p^4)) = 3 - 6 * (p : ZMod (p^4))^3 *
      (((bernoulli (p-3)).num : ZMod (p^4)) * ((bernoulli (p-3)).den : ZMod (p^4))⁻¹) := by
  refine ⟨den_unit h, ?_⟩
  have hchoose := chooseThree 4 h
  have hF := (expansion h).1
  have htri := triangle_mod (p := p)
  have hscale := mixed_scale_eq h
  rw [hchoose, hF]
  change 3 * (1 + 6 * (p : ZMod (p^4))^2 *
      second (recip 4 p) p) =
    3 - 6 * (p : ZMod (p^4))^3 * B p
  linear_combination 6 * htri - 6 * hscale


namespace A005809
open Finset

variable {p : ℕ} [hp : Fact p.Prime]
local notation "R" => ZMod (p^4)

lemma choose_two_mod_four (h : 5 ≤ p) :
    3 * (↑((2*p-1).choose (p-1)) - 1 : R) = -2 * (p : R)^3 * B p := by
  rw [show 2*p-1=p+(p-1) by omega, ← choose_prod 4, (expansion h).2]
  linear_combination 2 * triangle_mod (p := p) - 2 * mixed_scale_eq h

private lemma criterion (h : 5 ≤ p) : (p : R)^3 * B p = 0 ↔
    (p : ℤ) ∣ (bernoulli (p-3)).num := by
  have hd : ((bernoulli (p-3)).den : ZMod p) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff]
    exact bernoulli_den (by omega)
  rw [scaled_zero 3, redB h, Rat.cast_def, div_eq_zero_iff, or_iff_left hd,
    ZMod.intCast_zmod_eq_zero_iff_dvd]

private lemma smallUnits (h : 5 ≤ p) : IsUnit (2 : R) ∧ IsUnit (3 : R) := by
  constructor
  · simpa using unitOfSmall 4 (mem_Ico.mpr (by omega) : 2 ∈ Ico 1 p)
  · simpa using unitOfSmall 4 (mem_Ico.mpr (by omega) : 3 ∈ Ico 1 p)

/-- Theorem A(2), with ordinary natural subtraction on the left. -/
theorem choose_three_iff (h : 5 ≤ p) : p^4 ∣ (3*p).choose p - 3 ↔
    (p : ℤ) ∣ (bernoulli (p-3)).num := by
  have ge : 3 ≤ (3*p).choose p := by
    have e := Nat.choose_le_choose p (by omega : p+1 ≤ 3*p)
    rw [Nat.choose_succ_self_right] at e
    omega
  obtain ⟨u,v⟩ := smallUnits h
  have six : IsUnit (6 : R) := by convert u.mul v using 1; norm_num
  rw [← ZMod.natCast_eq_zero_iff, Nat.cast_sub ge, Nat.cast_ofNat, (a005809_A p h).2,
    ← criterion h, ← six.mul_right_inj (b := (p : R)^3 * B p) (c := 0), mul_zero]
  change ((3 - 6 * (p : R)^3 * B p) - 3 = 0) ↔ _
  ring_nf
  simp

/-- The classical binomial definition of Wolstenholme primality. -/
theorem wolstenholme_iff (h : 5 ≤ p) : p^4 ∣ (2*p-1).choose (p-1) - 1 ↔
    (p : ℤ) ∣ (bernoulli (p-3)).num := by
  have ge : 1 ≤ (2*p-1).choose (p-1) := Nat.choose_pos (by omega)
  obtain ⟨u,v⟩ := smallUnits h
  rw [← ZMod.natCast_eq_zero_iff, Nat.cast_sub ge, Nat.cast_one, ← v.mul_right_inj,
    mul_zero, choose_two_mod_four h, neg_mul, neg_mul, neg_eq_zero, mul_assoc,
    ← criterion h, ← u.mul_right_inj (b := (p : R)^3 * B p) (c := 0), mul_zero]

theorem choose_three_iff_wolstenholme (h : 5 ≤ p) :
    p^4 ∣ (3*p).choose p - 3 ↔ p^4 ∣ (2*p-1).choose (p-1) - 1 :=
  (choose_three_iff h).trans (wolstenholme_iff h).symm

end A005809

/-! ## Precision five and the harmonic valuation -/

open Finset
namespace A005809
section Fourth
variable {S : Type*} [CommRing S] (f : ℕ → S)

def moment (k n : ℕ) := ∑ i ∈ Ico 1 n, f i ^ k

-- Newton's identities through degree four, used only for the last coefficient.
lemma newton {n : ℕ} (hn : 1 ≤ n) :
    2 * second f n = first f n ^ 2 - moment f 2 n ∧
    3 * third f n = second f n * first f n - first f n * moment f 2 n + moment f 3 n ∧
    4 * fourth f n = third f n * first f n - second f n * moment f 2 n +
      first f n * moment f 3 n - moment f 4 n := by
  induction n, hn using Nat.le_induction with
  | base => simp [first, second, third, fourth, moment]
  | succ n hn ih =>
    have h1 : first f (n+1) = first f n + f n := sum_Ico_succ_top hn _
    have h2 : second f (n+1) = second f n + first f n * f n := sum_Ico_succ_top hn _
    have h3 : third f (n+1) = third f n + second f n * f n := sum_Ico_succ_top hn _
    have h4 : fourth f (n+1) = fourth f n + third f n * f n := sum_Ico_succ_top hn _
    have mk (k) : moment f k (n+1) = moment f k n + f n ^ k := sum_Ico_succ_top hn _
    rw [h1,h2,h3,h4,mk,mk,mk]
    refine ⟨?_, ?_, ?_⟩
    · linear_combination ih.1
    · linear_combination ih.2.1 + f n * ih.1
    · linear_combination ih.2.2 + f n * ih.2.1

end Fourth

variable {p : ℕ} [hp : Fact p.Prime]
local notation "R" => ZMod (p^5)

private lemma vanish (h : 7 ≤ p) (k : ℕ) (hk : k ∈ Ico 1 5) :
    red 4 p (moment (recip 5 p) k p) = 0 := by
  have hk' := mem_Ico.mp hk
  unfold moment
  rw [map_sum]
  trans ∑ i ∈ Ico 1 p, (i : ZMod p)^(p-1-k)
  · apply sum_congr rfl
    intro i hi
    have hi' := mem_Ico.mp hi
    have ne := nz hi'.1 hi'.2
    rw [map_pow, redRecip 4 hi]
    apply mul_right_cancel₀ (pow_ne_zero k ne)
    rw [← mul_pow, inv_mul_cancel₀ ne, one_pow, ← pow_add, Nat.sub_add_cancel (by omega),
      ZMod.pow_card_sub_one_eq_one ne]
  · rw [powerSum, ite_eq_right (Nat.not_dvd_of_pos_of_lt (by omega) (by omega))]

private lemma fourth_zero (h : 7 ≤ p) : (p : R)^4 * fourth (recip 5 p) p = 0 := by
  rw [scaled_zero 4]
  have z (k : ℕ) (hk : k ∈ Ico 1 5) := vanish h k hk
  have e := congrArg (red 4 p) (newton (recip 5 p) (by omega : 1 ≤ p)).2.2
  have e1 : red 4 p (first (recip 5 p) p) = 0 := by simpa [moment, first] using z 1 (by decide)
  simp only [map_mul, map_add, map_sub, map_ofNat, e1, z 2 (by decide), z 3 (by decide),
    z 4 (by decide), mul_zero, zero_sub, neg_zero, zero_add] at e
  have n4 : (4 : ZMod p) ≠ 0 := by simpa using nz (by decide : 0 < 4) (by omega : 4 < p)
  exact (mul_eq_zero.mp e).resolve_left n4

theorem harmonic_congruence (h : 7 ≤ p) :
    ((3*p).choose p : R) - 3 = 18 * (p : R) * first (recip 5 p) p := by
  have a := reflect 5 (by omega : 5 ≤ p) 0
  have b := reflect 5 (by omega : 5 ≤ p) (p : R)
  have exp (k : R) : F 5 p (k * (p : R)) = 1 + (k * (p : R)) * first (recip 5 p) p +
      (k * (p : R))^2 * second (recip 5 p) p + (k * (p : R))^3 * third (recip 5 p) p := by
    unfold F
    rw [expand5 _ _ (by rw [mul_pow, ← Nat.cast_pow, ZMod.natCast_self, mul_zero]) (by omega),
      mul_pow _ _ 4, mul_assoc (k^4), fourth_zero h, mul_zero, add_zero]
  have ep := exp 1
  rw [one_mul] at ep
  rw [sub_zero, show -(p : R) = -1 * (p : R) by ring, exp, show F 5 p 0 = 1 by simp [F]] at a
  rw [show -(p : R) - (p : R) = -2 * (p : R) by ring, exp, ep] at b
  rw [chooseThree 5 (by omega : 5 ≤ p), exp]
  linear_combination 30 * a - 6 * b

-- Clear the harmonic denominator using (p-1)! in ℚ and in ZMod (p^5).
private def numerator (p : ℕ) := ∑ i ∈ Ico 1 p, (p-1).factorial / i

omit hp in
private lemma denom_dvd {i : ℕ} (hi : i ∈ Ico 1 p) : i ∣ (p-1).factorial := by
  have := mem_Ico.mp hi
  exact Nat.dvd_factorial this.1 (by omega)

omit hp in
private lemma harmonic_eq : harmonic (p-1) = (numerator p : ℚ) / (p-1).factorial := by
  rw [eq_div_iff (by positivity), numerator, Nat.cast_sum, sum_Ico_eq_sum_range, harmonic, sum_mul]
  apply sum_congr rfl
  intro i hi
  have hi' := mem_range.mp hi
  rw [Nat.cast_div_charZero (denom_dvd (mem_Ico.mpr (by omega) : 1+i ∈ Ico 1 p)),
    Nat.add_comm 1, div_eq_mul_inv, mul_comm]

private lemma denom_unit : ¬ p ∣ (p-1).factorial := by
  rw [← ZMod.natCast_eq_zero_iff, Nat.factorial_eq_prod_range_add_one, Nat.cast_prod]
  apply prod_ne_zero_iff.mpr
  intro i hi
  have := mem_range.mp hi
  exact nz (by omega) (by omega)

private lemma harmonic_cast : first (recip 5 p) p * (↑(p-1).factorial : R) = ↑(numerator p) := by
  rw [first, sum_mul, numerator, Nat.cast_sum]
  apply sum_congr rfl
  intro i hi
  apply (unitOfSmall 5 hi).mul_left_cancel
  rw [← mul_assoc, cancelRecip 5 hi, one_mul, ← Nat.cast_mul, Nat.mul_div_cancel' (denom_dvd hi)]

omit hp in
private lemma numerator_ne (h : 7 ≤ p) : numerator p ≠ 0 := by
  have e := harmonic_pos (by omega : p-1 ≠ 0)
  rw [harmonic_eq] at e
  intro z
  simp [z] at e

private lemma valNumerator (h : 7 ≤ p) :
    padicValRat p (harmonic (p-1)) = ↑(multiplicity p (numerator p)) := by
  rw [harmonic_eq, padicValRat.div (by exact_mod_cast numerator_ne h) (by positivity),
    padicValRat.of_nat, padicValRat.of_nat, multiplicity_eq_zero_of_not_dvd denom_unit]
  simp

private lemma cleared (h : 7 ≤ p) :
    ((3*p).choose p - 3) * (p-1).factorial ≡ 18 * p * numerator p [MOD p^5] := by
  have ge : 3 ≤ (3*p).choose p := by
    have e := Nat.choose_le_choose p (by omega : p+1 ≤ 3*p)
    rw [Nat.choose_succ_self_right] at e
    omega
  rw [← ZMod.natCast_eq_natCast_iff, Nat.cast_mul, Nat.cast_sub ge, Nat.cast_ofNat,
    harmonic_congruence h, Nat.cast_mul, Nat.cast_mul, Nat.cast_ofNat, mul_assoc,
    harmonic_cast]

omit hp in
private lemma choose_gt (h : 7 ≤ p) : (3*p).choose p - 3 ≠ 0 := by
  have e := Nat.choose_le_choose p (by omega : p+1 ≤ 3*p)
  rw [Nat.choose_succ_self_right] at e
  omega

private lemma val_iff (h : 7 ≤ p) {k : ℕ} (hk : k ≤ 5) :
    k ≤ multiplicity p ((3*p).choose p - 3) ↔ k ≤ 1 + multiplicity p (numerator p) := by
  have pos := choose_gt h
  have h18 : ¬p ∣ 18 := by
    rw [show 18 = 2*3*3 by decide, hp.out.dvd_mul, hp.out.dvd_mul]
    have h2 := Nat.not_dvd_of_pos_of_lt (by decide : 0 < 2) (by omega : 2 < p)
    have h3 := Nat.not_dvd_of_pos_of_lt (by decide : 0 < 3) (by omega : 3 < p)
    simp [h2,h3]
  have t := (cleared h).dvd_iff (pow_dvd_pow p hk)
  have nn := numerator_ne h
  have pp := hp.out.pos
  rw [multiplicity_dvd_iff_le (mul_ne_zero pos (Nat.factorial_ne_zero _)),
    multiplicity_dvd_iff_le (mul_ne_zero (by positivity) nn),
    Nat.multiplicity_mul pos (Nat.factorial_ne_zero _), Nat.multiplicity_mul (by positivity) nn,
    Nat.multiplicity_mul (by decide) pp.ne', Nat.Prime.multiplicity_self,
    multiplicity_eq_zero_of_not_dvd denom_unit, multiplicity_eq_zero_of_not_dvd h18,
    add_zero, zero_add] at t
  exact t

/-- Theorem A(3), with the valuation hypothesis from §3.2. -/
theorem valuation_eq (h : 7 ≤ p) (hv : padicValRat p (harmonic (p-1)) ≤ 3) :
    (multiplicity p ((3*p).choose p - 3) : ℤ) = padicValRat p (harmonic (p-1)) + 1 := by
  rw [valNumerator h] at hv ⊢
  have lo := val_iff h (k := 1 + multiplicity p (numerator p)) (by omega)
  have hi := val_iff h (k := 2 + multiplicity p (numerator p)) (by omega)
  omega

/-- The divisibility consequence at the next precision, written with a rational valuation. -/
theorem fifth_iff (h : 7 ≤ p) : p^5 ∣ (3*p).choose p - 3 ↔
    4 ≤ padicValRat p (harmonic (p-1)) := by
  rw [multiplicity_dvd_iff_le (choose_gt h), val_iff h (by decide), valNumerator h]
  omega

end A005809

#print axioms a005809_A
#print axioms A005809.choose_three_iff
#print axioms A005809.wolstenholme_iff
#print axioms A005809.choose_three_iff_wolstenholme
#print axioms A005809.harmonic_congruence
#print axioms A005809.valuation_eq
#print axioms A005809.fifth_iff
