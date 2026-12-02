import Levine.FiveHatThirdData

/-! The row price is a nonnegative sum of genuine exterior inequalities.
Incidence and vertex coefficients are a sparse way to verify all its scalar
values. The final term charges the actual heavier side of a duplicated bin. -/

namespace Levine.FiveHats.Third

open Certificate FiniteGame Finset HiddenSigns
open Distinct (Label Mode average)
open Exclusions (Slot)
open scoped BigOperators

def posBit (x : FlipPattern) (i : Head) : ℤ := if Flips.visible x i then 1 else 0

def edgeCoeff (a : Normal) (r : Label) (i : Head) : ℤ :=
  ∑ v : Slot, edgeWeight a v * (
    (if (Exclusions.edge 2 v).1=i then Exclusions.phase r v else 0) -
    (if (Exclusions.edge 2 v).2=i then Exclusions.phase r v else 0))

structure PriceChecks (a : Normal) : Prop where
  edges (v : Slot) : (∑ t : Slot, if SevenHat.oddDot (t.val+1) (v.val+1) then cutWeight a t else 0) =
    edgeWeight a v
  coeff (r : Label) (i : Head) : edgeCoeff a r i = vertexCoeff a r i
  score (x : FlipPattern) (r : Label) : (∑ i, vertexCoeff a r i * posBit x i) = tabScore a x r
  point (x : FlipPattern) (r : Label) (side os : Bool) :
    scale a * cost (template a) x (routed a side r os) + tabScore a x r + favor a side r x ≤ cap a x
  total : 5*(∑ x, cap a x) - 32*16*(∑ v, cutWeight a v) ≤ 160*scale a

theorem PriceChecks.raw_eq {a : Normal} (h : PriceChecks a) (x : FlipPattern) (r : Label) :
    raw a x r = tabScore a x r := by
  let atom := fun (v : Slot) => (posBit x (Exclusions.edge 2 v).1 - posBit x (Exclusions.edge 2 v).2) *
    Exclusions.phase r v
  have bit_eq (i : Head) : Exclusions.bit (graphWord x) i = posBit x i := by
    change FiveHatAnchor.bit (FiveHatAnchor.code (Flips.visible x)) i = _
    rw [FiveHatAnchor.bit_code]
    rfl
  have byEdge : raw a x r = ∑ v, edgeWeight a v * atom v := by
    unfold raw Exclusions.exterior
    simp_rw [bit_eq, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply sum_congr rfl
    intro v _
    rw [← h.edges,Finset.sum_mul]
    apply sum_congr rfl
    intro t _
    by_cases hdot : SevenHat.oddDot (t.val+1) (v.val+1) <;> simp [hdot,atom]
  rw [byEdge,← h.score]
  simp_rw [← h.coeff,edgeCoeff,Finset.sum_mul]
  rw [Finset.sum_comm (s := (univ : Finset Head))]
  apply sum_congr rfl
  intro v _
  simp only [mul_assoc, ← Finset.mul_sum]
  congr 1
  simp [atom,sub_mul,ite_mul,Finset.sum_sub_distrib]
  ring

theorem cutWeight_nonneg (a : Normal) (v : Slot) : 0 ≤ cutWeight a v := Int.natCast_nonneg _

theorem allowance_nonneg (a : Normal) (b : Bool) (r : Label) : 0 ≤ allowance a b r := by
  unfold allowance
  split
  · exact Int.natCast_nonneg _
  · rfl

theorem scale_positive : ∀ a, 0 < scale a := by decide

def exteriorMean {m : ℕ} (g : FlipPattern → Word m → Label) (v : Slot) : ℚ :=
  average fun x h => (Exclusions.exterior 2 v (graphWord x) (g x h) : ℚ)

private theorem weighted_rows {m : ℕ} (a : Normal) (g : FlipPattern → Word m → Label)
    (rows : ∀ v, 16/5 ≤ exteriorMean g v) :
    (∑ v, (cutWeight a v : ℚ))*(16/5) ≤ average (fun x h => (raw a x (g x h) : ℚ)) := by
  calc
    _ = ∑ v, (cutWeight a v : ℚ)*(16/5) := Finset.sum_mul _ _ _
    _ ≤ ∑ v, (cutWeight a v : ℚ)*exteriorMean g v :=
      sum_le_sum fun v _ => mul_le_mul_of_nonneg_left (rows v) (by exact_mod_cast cutWeight_nonneg a v)
    _ = _ := by
      simp only [raw,Int.cast_sum,Int.cast_mul]
      rw [FirstCycle.average_sum]
      exact sum_congr rfl fun v _ => (FirstCycle.average_scale _ _).symm

/-- The mass of a physical output inside a mixed reference cell, with
all five-hat inputs and the complete hidden stack included. -/
def inputMass {m : ℕ} {L : Type*} [DecidableEq L] (t : Template)
    (choose : FlipPattern → Word m → L) (out : L) (i : Head) : ℚ :=
  average fun x h => if rawCell t x=i.val ∧ choose x h=out then 1 else 0

def Heavier {m : ℕ} {L : Type*} [DecidableEq L] (a : Normal)
    (choose : FlipPattern → Word m → L) (side : L → Bool) : Prop :=
  ∀ out, inputMass (template a) choose out (ordered a (side out)).2 ≤
    inputMass (template a) choose out (ordered a (side out)).1

theorem exists_heavier {m : ℕ} {L : Type*} [DecidableEq L] (a : Normal)
    (choose : FlipPattern → Word m → L) : ∃ side, Heavier a choose side := by
  let p := (pair a).getD (0,0)
  let w := inputMass (template a) choose
  refine ⟨fun out => decide (w out p.2 ≤ w out p.1),?_⟩
  intro out
  by_cases order : w out p.2 ≤ w out p.1
  · simpa only [order,decide_true,ordered,↓reduceIte,p,w] using order
  · simpa only [order,decide_false,ordered,↓reduceIte,p,w] using (le_of_not_ge order)

/-- Apply the heavier-side inequality independently at each physical
output. Its four-bit label may be shared by several such outputs. -/
theorem favor_nonneg {m : ℕ} {L : Type*} [Fintype L] [DecidableEq L] (a : Normal)
    (choose : FlipPattern → Word m → L) (label : L → Label) (side : L → Bool)
    (heavy : Heavier a choose side) :
    0 ≤ average (fun x h => (favor a (side (choose x h)) (label (choose x h)) x : ℚ)) := by
  let inc := fun (out : L) (i : Head) (x : FlipPattern) (h : Word m) =>
    if rawCell (template a) x=i.val ∧ choose x h=out then (1 : ℚ) else 0
  let w := fun out => (allowance a (side out) (label out) : ℚ)
  let charge := fun out x h => w out *
    (inc out (ordered a (side out)).1 x h - inc out (ordered a (side out)).2 x h)
  have expand (x : FlipPattern) (h : Word m) : (favor a (side (choose x h)) (label (choose x h)) x : ℚ) =
      ∑ out, charge out x h := by
    rw [Finset.sum_eq_single (choose x h)]
    · dsimp [charge,inc,w,favor]
      push_cast
      split <;> split <;> simp_all
    · intro out _ different
      simp [charge,inc,Ne.symm different]
    · simp
  simp_rw [expand]
  rw [FirstCycle.average_sum]
  apply sum_nonneg
  intro out _
  have wpos : 0 ≤ w out := by
    dsimp only [w]
    exact_mod_cast allowance_nonneg a (side out) (label out)
  rw [show average (charge out) = w out * (inputMass (template a) choose out (ordered a (side out)).1 -
        inputMass (template a) choose out (ordered a (side out)).2) by
    unfold charge
    rw [FirstCycle.average_scale,Distinct.average_sub]
    rfl]
  exact mul_nonneg wpos (sub_nonneg.mpr (heavy out))

theorem paid {m : ℕ} {L : Type*} [Fintype L] [DecidableEq L] (a : Normal) (cert : PriceChecks a)
    (choose : FlipPattern → Word m → L) (label : L → Label) (side : L → Bool)
    (heavy : Heavier a choose side) (os : FlipPattern → Word m → Bool)
    (rows : ∀ v, 16/5 ≤ exteriorMean (fun x h => label (choose x h)) v) :
    average (fun x h => (cost (template a) x (routed a (side (choose x h)) (label (choose x h)) (os x h)) : ℚ)) ≤ 1 := by
  let g := fun x h => label (choose x h)
  let u := fun x h => (cost (template a) x (routed a (side (choose x h)) (g x h) (os x h)) : ℚ)
  have point (x h) : (scale a : ℚ)*u x h + (raw a x (g x h) : ℚ) +
      (favor a (side (choose x h)) (g x h) x : ℚ) ≤ (cap a x : ℚ) := by
    have p := cert.point x (g x h) (side (choose x h)) (os x h)
    rw [← cert.raw_eq] at p
    dsimp only [u]
    exact_mod_cast p
  have avg := Distinct.average_mono point
  rw [Distinct.average_add,Distinct.average_add,FirstCycle.average_scale,Distinct.average_visible] at avg
  simp only [Distinct.uniform, ← Finset.mul_sum] at avg
  have sw : (∑ v, (cutWeight a v : ℚ)) * (16/5) ≤ _ := weighted_rows a g rows
  have pos := favor_nonneg a choose label side heavy
  have lim : (5:ℚ)*(∑ x,(cap a x : ℚ)) - 32*16*(∑ v,(cutWeight a v : ℚ)) ≤ 160*scale a := by
    exact_mod_cast cert.total
  have hscale : (0 : ℚ) < scale a := by exact_mod_cast scale_positive a
  apply (mul_le_mul_iff_right₀ hscale).mp
  change (scale a : ℚ)*average u ≤ (scale a : ℚ)*1
  change 0 ≤ average (fun x h => (favor a (side (choose x h)) (g x h) x : ℚ)) at pos
  linarith

end Levine.FiveHats.Third
