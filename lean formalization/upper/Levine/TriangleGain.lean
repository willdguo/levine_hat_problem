import Levine.TriangleResponse

/-! The six target words partition into three pairs, one for each
remaining quarter. The canonical response fixes the other two quarters. -/

namespace Levine.Triangle

open FiniteGame Finset
open scoped BigOperators Classical

def cycleNext (i : Fin 3) : Fin 3 := if i=0 then 1 else if i=1 then 2 else 0
def cyclePrev (i : Fin 3) : Fin 3 := if i=0 then 2 else if i=1 then 0 else 1

private theorem prev_next : ∀ i : Fin 3, cyclePrev (cycleNext i)=i := by decide
private theorem edge_bits : ∀ z : Word 3, ¬ mono z →
    z (forward z)=true ∧ z (cycleNext (forward z))=false := by decide
private theorem fixed_winner : ∀ z : Word 3, ¬ mono z → ∀ b : Fin 3, b ≠ cycleNext (backward z) →
    (b=backward z ∧ z b=true) ∨ (cycleNext b=backward z ∧ z b=false) := by decide

def freeQuarter (z : Word 3) := cycleNext (backward z)

private def targetCode (z : {z : Word 3 // ¬mono z}) : Fin 3 × Bool :=
  (freeQuarter z.val, z.val (freeQuarter z.val))

private theorem code_bijective : Function.Bijective targetCode := by constructor <;> decide +kernel

private theorem sum_targets (f : Fin 3 → Bool → ℝ) :
    (∑ z : Word 3, if ¬ mono z then f (freeQuarter z) (z (freeQuarter z)) else 0) =
      ∑ a : Fin 3, (f a false + f a true) := by
  let Z := (univ : Finset (Word 3)).filter fun z => ¬ mono z
  have H : (∑ z ∈ Z, f (freeQuarter z) (z (freeQuarter z))) =
      ∑ z : {z : Word 3 // ¬mono z}, f (freeQuarter z.val) (z.val (freeQuarter z.val)) :=
    Finset.sum_subtype Z (fun z => by simp [Z]) _
  rw [← Finset.sum_filter]
  rw [H]
  have e := (Equiv.ofBijective targetCode code_bijective).sum_comp (fun z => f z.1 z.2)
  rw [Fintype.sum_prod_type] at e
  simp only [show (univ : Finset Bool) = {false,true} by decide,
    Finset.sum_insert (by decide : false ∉ ({true}:Finset Bool)), Finset.sum_singleton] at e
  exact e

noncomputable def changedFraction {n : ℕ} (C : Word n → Option (Fin 3)) (i : Fin 3) :=
  4*(𝔼 x : Word n, if C x=some i then (1:ℝ) else 0)

theorem moment_bounds {n : ℕ} (C : Word n → Option (Fin 3)) (i : Fin 3) (k : Fin n) :
    -changedFraction C i ≤ changedMoment C i k ∧ changedMoment C i k ≤ changedFraction C i := by
  have lo (x : Word n) : -(if C x=some i then (1:ℝ) else 0) ≤
      if C x=some i then sign (x k) else 0 := by
    by_cases h : C x=some i <;> cases hx : x k <;> norm_num [h,sign]
  have hi (x : Word n) : (if C x=some i then sign (x k) else 0) ≤
      if C x=some i then (1:ℝ) else 0 := by
    by_cases h : C x=some i <;> cases hx : x k <;> norm_num [h,sign]
  have h₁ := Finset.expect_le_expect (s:=(univ : Finset (Word n))) (fun x _ => lo x)
  have h₂ := Finset.expect_le_expect (s:=(univ : Finset (Word n))) (fun x _ => hi x)
  rw [Finset.expect_neg_distrib] at h₁
  unfold changedFraction changedMoment
  constructor <;> linarith

theorem edge_moments {n : ℕ} (ex : Fin 3 ↪ Fin n) (g : Strategy n)
    (group : Fin n → Option (Fin 3)) (base : Word n) (i : Fin 3) :
    let C := changedClass ex g group base
    changedMoment C i (ex i)=changedFraction C i ∧
      changedMoment C i (ex (cycleNext i))= -changedFraction C i := by
  let C := changedClass ex g group base
  have fixed (x : Word n) (h : C x = some i) : x (ex i)=true ∧ x (ex (cycleNext i))=false := by
    dsimp only [C,changedClass] at h
    split_ifs at h with p
    · have hm := (Finset.mem_filter.mp p.1).2.1
      have hi := Option.some.inj h
      rw [← hi]
      exact edge_bits (headWord ex x) hm
  have plus (x : Word n) : (if C x=some i then sign (x (ex i)) else 0) =
      if C x=some i then (1:ℝ) else 0 := by
    by_cases h : C x=some i
    · simp [h,(fixed x h).1,sign]
    · simp [h]
  have minus (x : Word n) : (if C x=some i then sign (x (ex (cycleNext i))) else 0) =
      -(if C x=some i then (1:ℝ) else 0) := by
    by_cases h : C x=some i
    · simp [h,(fixed x h).2,sign]
    · simp [h]
  change changedMoment C i _ = changedFraction C i ∧ changedMoment C i _ = -changedFraction C i
  simp only [changedMoment, changedFraction, plus, minus, Finset.expect_neg_distrib, mul_neg]
  trivial

theorem winning_head_shift {κ : Type*} (heads : Fin 3 → κ) (v : Fin 3 → κ → ℝ) (t : Fin 3 → ℝ)
    (edges : ∀ i, v i (heads i) = t i ∧ v i (heads (cycleNext i)) = -t i)
    (z : Word 3) (hm : ¬ mono z) :
    (∑ b, sign (z b) * v b (heads (backward z))) =
      (∑ b, t b)-t (freeQuarter z)+sign (z (freeQuarter z))*
        v (freeQuarter z) (heads (cyclePrev (freeQuarter z))) := by
  let a := freeQuarter z
  have p (b : Fin 3) (hb : b∈(univ.erase a : Finset (Fin 3))) :
      sign (z b)*v b (heads (backward z)) = t b := by
    rcases fixed_winner z hm b (Finset.mem_erase.mp hb).1 with ⟨hw,h⟩ | ⟨hw,h⟩
    · rw [← hw, (edges b).1, h]; norm_num [sign]
    · rw [← hw, (edges b).2, h]; norm_num [sign]
  have parts := Finset.sum_congr rfl p
  rw [← Finset.sum_erase_add univ (fun b => sign (z b)*v b (heads (backward z))) (mem_univ a),
      ← Finset.sum_erase_add univ t (mem_univ a), parts]
  simp [a,freeQuarter,prev_next]

/-- Once the auxiliary signs are exposed, all eight target triples are
uniform. The exact two-target comparison gives a coefficient of 5/8. -/
theorem mean_corrected_gain (t v : Fin 3 → ℝ) (T : ℝ) (hT : T=∑ i,t i)
    (ht : ∀ i, 0 ≤ t i) (hv : ∀ i, -t i ≤ v i ∧ v i ≤ t i) :
    (𝔼 z : Word 3, if ¬mono z then max (T-1/4-
      (t (freeQuarter z)-sign (z (freeQuarter z))*v (freeQuarter z))/2) 0 else 0)
      ≤ (5/8)*max (T-1/4) 0 := by
  let F (i : Fin 3) (b : Bool) := max (T-1/4-(t i-sign b*v i)/2) 0
  have h (i : Fin 3) : F i false+F i true ≤ max (T-1/4) 0 + max (T-t i-1/4) 0 := by
    have H := pair_response (a:=T-1/4) (hv i).1 (hv i).2
    rw [show T-1/4-t i=T-t i-1/4 by ring] at H
    simpa [F,sign] using H
  have H := Finset.sum_le_sum (s:=(univ : Finset (Fin 3))) (fun i _ => h i)
  simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul, Nat.cast_ofNat] at H
  rw [Fintype.expect_eq_sum_div_card]
  change (∑ z : Word 3, if ¬mono z then F (freeQuarter z) (z (freeQuarter z)) else 0)/_ ≤ _
  rw [sum_targets, show Fintype.card (Word 3)=8 by simp [Word]]
  push_cast
  rw [Finset.sum_add_distrib]
  linarith [three_quarter_response t ht T hT]

end Levine.Triangle
