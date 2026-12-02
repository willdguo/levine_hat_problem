import Levine.TriangleExterior
import Levine.TrianglePrescription
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Logic.Equiv.Prod

/-! Summing the exterior estimate over the eight target triples under
the actual product law of the physical output hats. -/

namespace Levine.Triangle

open Finset FiniteGame
open scoped BigOperators Classical

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def mismatchBits (target y : ι → Bool) (j : ι) := if target j then !y j else y j

private def mismatchEquiv (target : ι → Bool) : (ι → Bool) ≃ (ι → Bool) where
  toFun := mismatchBits target
  invFun := mismatchBits target
  left_inv x := by funext j; cases h : target j <;> simp [mismatchBits,h]
  right_inv x := by funext j; cases h : target j <;> simp [mismatchBits,h]

omit [Fintype ι] [DecidableEq ι] in
private theorem mismatch_false (target y : ι → Bool) (j : ι) :
    mismatchBits target y j = false ↔ y j=target j := by
  cases h : target j <;> cases k : y j <;> simp [mismatchBits,h,k]

abbrev Light (heavy : Finset ι) := {j : ι // j ∉ heavy}

/-- Conditioning on the prescribed heavy signs costs exactly one
factor 1/2 per heavy hat and leaves all light mismatch bits independent. -/
theorem heavy_average (heavy : Finset ι) (target : ι → Bool) (F : (Light heavy → Bool) → ℝ) :
    (𝔼 y : ι → Bool, if ∀ j ∈ heavy, y j=target j then
      F (fun j => mismatchBits target y j.val) else 0) =
    (𝔼 b, F b)/(2:ℝ)^heavy.card := by
  let split := (mismatchEquiv target).trans (Equiv.piEquivPiSubtypeProd (fun j => j∈heavy) (fun _ => Bool))
  let zeros : heavy → Bool := fun _ => false
  have iff (y : ι → Bool) :
      ((split y).1= zeros) ↔ ∀ j ∈ heavy, y j=target j := by
    constructor
    · intro h j hj
      exact (mismatch_false target y j).mp (congrFun h ⟨j,hj⟩)
    · intro h
      funext j
      exact (mismatch_false target y j.val).mpr (h j.val j.property)
  trans (𝔼 q : (heavy → Bool) × (Light heavy → Bool), if q.1=zeros then F q.2 else 0)
  · apply Fintype.expect_equiv split
    intro y
    by_cases same : (split y).1 = zeros
    · rw [if_pos ((iff y).mp same), if_pos same]
      rfl
    · rw [if_neg (fun h => same ((iff y).mpr h)), if_neg same]
  · simp only [Fintype.expect_eq_sum_div_card, Fintype.sum_prod_type, Finset.sum_ite_irrel,
      Finset.sum_const_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true, Fintype.card_prod,
      Nat.cast_mul, Fintype.card_fun, Fintype.card_bool, Fintype.card_coe, Nat.cast_pow, Nat.cast_ofNat]
    ring

private theorem light_le_total (heavy : Finset ι) (w : ι → ℝ) (hw : ∀ j, 0 ≤ w j)
    (b : ι → Bool) :
    mismatchMass (fun j : Light heavy => w j.val) (fun j => b j.val) ≤ mismatchMass w b := by
  let F (j : ι) := if b j then w j else 0
  have e := Fintype.sum_subtype_add_sum_subtype (fun j => j∈heavy) F
  change (∑ j : Light heavy, F j) ≤ ∑ j, F j
  rw [← e]
  apply le_add_of_nonneg_left
  exact Finset.sum_nonneg fun j _ => by dsimp only [F]; split_ifs <;> first | apply hw | rfl

omit [DecidableEq ι] in
/-- Whenever a high word has less than s mismatch mass, every label
whose weight exceeds s has the prescribed sign. -/
theorem heavy_correct (w : ι → ℝ) (hw : ∀ j, 0 ≤ w j) (b target : ι → Bool)
    {s : ℝ} (h : mismatchMass w (mismatchBits target b) < s) :
    ∀ j, s < w j → b j = target j := by
  intro j hj
  apply (mismatch_false target b j).mp
  by_contra hn
  have hb : mismatchBits target b j = true := Bool.eq_true_of_not_eq_false hn
  let F (k : ι) := if mismatchBits target b k then w k else 0
  have nn (k : ι) : 0 ≤ F k := by dsimp only [F]; split_ifs <;> first | apply hw | rfl
  have lb := Finset.single_le_sum (s := (Finset.univ : Finset ι)) (f:=F) (fun k _ => nn k) (mem_univ j)
  have eq : F j=w j := by simp [F,hb]
  rw [eq] at lb
  change (∑ k, F k) < s at h
  linarith

/-- The two local prices need only give a target triple for each high
word. The resulting exterior bound uses the original unconditioned
fair product law and the mass of the agreement subgroup. -/
theorem product_exterior_bound (B : (ι → Bool) → ℝ) (target : Word 3 → ι → Bool)
    (heavy : Finset ι) (w : ι → ℝ) (m : ℕ) {s L u a r cap : ℝ}
    (hw : ∀ j, 0 ≤ w j) (hh : ∀ j ∈ heavy, s<w j) (hu : 0 < u) (ha : 0 < a)
    (localPrice : ∀ y, L<B y → ∃ z : Word 3,
      mismatchMass w (mismatchBits (target z) y)<s ∧
      B y-L ≤ (32/13)*(s-mismatchMass w (mismatchBits (target z) y)))
    (reserve : (∑ j : Light heavy, min (w j.val/u) 1) = m+r/u) (hcap : m*u+r≤cap) :
    (𝔼 y, max (B y-L) 0) ≤ 8/(2:ℝ)^(heavy.card+m) * exteriorPrice s cap r u a := by
  let lightW (j : Light heavy) := w j.val
  let gain (bits : Light heavy → Bool) := max (s-mismatchMass lightW bits) 0
  let cover (y : ι → Bool) (z : Word 3) := if ∀ j ∈ heavy, y j=target z j then
    (32/13)*gain (fun j => mismatchBits (target z) y j.val) else 0
  have nn (y z) : 0 ≤ cover y z := by dsimp only [cover,gain]; split_ifs <;> positivity
  have point (y : ι → Bool) : max (B y-L) 0 ≤ ∑ z, cover y z := by
    by_cases high : L<B y
    · obtain ⟨z,small,price⟩ := localPrice y high
      have fixed (j : ι) (hj : j∈heavy) := heavy_correct w hw y (target z) small j (hh j hj)
      have lb := light_le_total heavy w hw (mismatchBits (target z) y)
      calc
        _ = B y-L := max_eq_left (by linarith)
        _ ≤ cover y z := by
          simp only [cover, if_pos fixed, gain, lightW]
          linarith [le_max_left (s-mismatchMass (fun j : Light heavy => w j.val)
            (fun j => mismatchBits (target z) y j.val)) 0]
        _ ≤ _ := Finset.single_le_sum (fun z _ => nn y z) (mem_univ z)
    · rw [max_eq_right (by linarith)]
      exact Finset.sum_nonneg fun z _ => nn y z
  have avg := Finset.expect_le_expect (s := (Finset.univ : Finset (ι→Bool))) (fun y _ => point y)
  rw [Finset.expect_sum_comm] at avg
  have hz (z : Word 3) : (𝔼 y, cover y z) = ((32/13)*(𝔼 bits, gain bits))/(2:ℝ)^heavy.card := by
    have h := heavy_average heavy (target z) (fun bits => (32/13)*gain bits)
    rw [← Finset.mul_expect] at h
    exact h
  simp_rw [hz] at avg
  have eight : Fintype.card (Word 3) = 8 := by simp [Word]
  simp only [Finset.sum_const, Finset.card_univ, eight, nsmul_eq_mul, Nat.cast_ofNat] at avg
  have P := exterior_price (s:=s) lightW m hu ha (fun j => hw j.val) reserve hcap
  change (32/13)*(2:ℝ)^m*(𝔼 bits, gain bits) ≤ _ at P
  have hm : (0:ℝ) < 2^m := by positivity
  have hh' : (0:ℝ) < 2^heavy.card := by positivity
  rw [pow_add]
  apply avg.trans
  calc
    _ = (8/(2^heavy.card * 2^m))*((32/13)*(2:ℝ)^m*(𝔼 bits, gain bits)) := by
      field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left P (by positivity)

end Levine.Triangle
