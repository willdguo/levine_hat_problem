import Levine.FiveHatFirstPhysical
import Levine.FiveHatPairedMass

/-! The two cyclic templates have one pair of coincident old frequencies
at each of five normals. A split is made separately for each actual
output hat. It retains all hidden input bits, so it also gives the
correct signed movement at every hidden input coordinate. -/

namespace Levine.FiveHats.Paired

open FiniteGame Finset HiddenSigns
open Distinct (Label)
open scoped BigOperators

def rawLabel (second : Bool) : Head → Label := if second then Distinct.labels else FirstCycle.labels

def mergedNormal (a : Fin 5) : Label := ![1,9,10,12,14] a

def sharedPair (second : Bool) (a : Fin 5) : Head × Head :=
  if second then ![(0,4),(3,4),(1,2),(0,1),(2,3)] a
  else ![(0,4),(1,2),(2,3),(0,1),(3,4)] a

/-- Two different cells have the same old frequency precisely when
their four-bit frequencies differ by the old normal. -/
theorem unique_shared_pair : ∀ (s : Bool) (a : Fin 5) (i j : Head),
    (rawLabel s i).val ^^^ (rawLabel s j).val = (mergedNormal a).val ↔
      (i,j) = sharedPair s a ∨ (j,i) = sharedPair s a := by decide +kernel

theorem different_pair : ∀ (s : Bool) (a : Fin 5), (sharedPair s a).1 ≠ (sharedPair s a).2 :=
  by decide +kernel

theorem different_raw : ∀ (s : Bool), Function.Injective (rawLabel s) := by decide +kernel

abbrev Atom (m : ℕ) := FlipPattern × Word m

def wordCell (second : Bool) (x : FlipPattern) : Head :=
  ⟨referenceCell second x % 5, Nat.mod_lt _ (by decide)⟩

theorem wordCell_of {s : Bool} {x : FlipPattern} {i : Head} (h : referenceCell s x = i.val) :
    wordCell s x = i := Fin.ext (by simp [wordCell, h, i.isLt])

/-- The selector returns its actual physical output hat. Equal full
frequencies on different physical hats remain distinguishable. -/
structure Inputs (m : ℕ) (L : Type*) where
  second : Bool
  anchor : Fin 5
  choose : FlipPattern → Word m → L

namespace Inputs

variable {m : ℕ} {L : Type*} [DecidableEq L] (p : Inputs m L)

def inCell (l : L) (c : Head) (q : Atom m) : Prop :=
  referenceCell p.second q.1 = c.val ∧ p.choose q.1 q.2 = l

instance (l : L) (c : Head) (q : Atom m) : Decidable (p.inCell l c q) :=
  inferInstanceAs (Decidable (_ ∧ _))

def mass (l : L) (c : Head) (q : Atom m) : ℚ :=
  if p.inCell l c q then (1/32) * weight m else 0

theorem mass_nonneg (l : L) (c : Head) (q : Atom m) : 0 ≤ p.mass l c q := by
  unfold mass
  split
  · exact mul_nonneg (by norm_num) (weight_nonneg m)
  · exact le_rfl

theorem mass_support {l : L} {c : Head} {q : Atom m} (h : 0 < p.mass l c q) :
    p.inCell l c q := by
  by_contra hn
  simp [mass, hn] at h

def firstIsHeavy (l : L) : Prop :=
  let ab := sharedPair p.second p.anchor
  (∑ q, p.mass l ab.2 q) ≤ ∑ q, p.mass l ab.1 q

instance (l : L) : Decidable (p.firstIsHeavy l) := inferInstanceAs (Decidable (_ ≤ _))

/-- A tie is assigned to the first cell in the ordered pair. -/
def heavy (l : L) : Head :=
  if p.firstIsHeavy l then (sharedPair p.second p.anchor).1 else (sharedPair p.second p.anchor).2

def light (l : L) : Head :=
  if p.firstIsHeavy l then (sharedPair p.second p.anchor).2 else (sharedPair p.second p.anchor).1

theorem different (l : L) : p.heavy l ≠ p.light l := by
  by_cases h : p.firstIsHeavy l
  · simpa [heavy, light, h] using different_pair p.second p.anchor
  · simpa [heavy, light, h] using Ne.symm (different_pair p.second p.anchor)

theorem larger_mass (l : L) : (∑ q, p.mass l (p.light l) q) ≤ ∑ q, p.mass l (p.heavy l) q := by
  by_cases h : p.firstIsHeavy l
  · simp only [heavy, light, h, ↓reduceIte]
    exact h
  · simp only [heavy, light, h, ↓reduceIte]
    exact le_of_not_ge h

noncomputable def split (l : L) : Split (p.mass l (p.heavy l)) (p.mass l (p.light l)) :=
  Classical.choice (split_exists _ _ (p.mass_nonneg l _) (p.mass_nonneg l _) (p.larger_mass l))

theorem single_support {l : L} {x : Atom m} (h : 0 < (p.split l).single x) :
    p.inCell l (p.heavy l) x := p.mass_support (h.trans_le ((p.split l).single_le x))

theorem joint_support {l : L} {x y : Atom m} (h : 0 < (p.split l).joint x y) :
    p.inCell l (p.heavy l) x ∧ p.inCell l (p.light l) y :=
  ⟨p.mass_support (h.trans_le ((p.split l).joint_le_heavy x y)),
    p.mass_support (h.trans_le ((p.split l).joint_le_light x y))⟩

/-- The sum over actual output hats is exactly the fair full-input mass
on this cell, for every function of the selector and its hidden input. -/
theorem sum_over_sites [Fintype L] (c : Head) (F : Atom m → L → ℚ) :
    (∑ l, ∑ q, F q l * p.mass l c q) =
      ∑ q : Atom m, if referenceCell p.second q.1 = c.val then
        F q (p.choose q.1 q.2) * ((1/32) * weight m) else 0 := by
  rw [sum_comm]
  apply sum_congr rfl
  intro q _
  by_cases hc : referenceCell p.second q.1 = c.val <;> simp [mass, inCell, hc, mul_ite]

/-- Difference of the actual physical hat's contribution from its
prescribed phase on this input. The test hat can be visible or hidden. -/
def change (z : FlipPattern) (target : ℤ) (u : Hat m) (q : Atom m) : ℚ :=
  (value q.1 q.2 u : ℚ) * ((target - wordSign z (wordCell p.second q.1) : ℤ) : ℚ)

/-- If the output frequency matches its heavy cell, the heavy input
contribution vanishes. Only the light cell moves to the positive bin. -/
theorem positive_changes (l : L) (z : FlipPattern) (u : Hat m) :
    let d := p.change z (wordSign z (p.heavy l)) u
    (∑ q, d q * p.mass l (p.heavy l) q) + (∑ q, d q * p.mass l (p.light l) q) =
      ∑ q, d q * p.mass l (p.light l) q := by
  dsimp only
  have hq (q : Atom m) : p.change z (wordSign z (p.heavy l)) u q * p.mass l (p.heavy l) q = 0 := by
    by_cases h : p.inCell l (p.heavy l) q
    · simp [change, wordCell_of h.1]
    · simp [mass, h]
  simp only [hq, Finset.sum_const_zero, zero_add]

/-- When the frequency matches the light cell, the residual heavy mass
changes its own sign. A paired move sends both inputs to the negative
heavy phase. This equality keeps the individual signs of every hidden hat. -/
theorem negative_changes (l : L) (z : FlipPattern) (u : Hat m) :
    let d := p.change z (-wordSign z (p.heavy l)) u
    (∑ q, d q * p.mass l (p.heavy l) q) + (∑ q, d q * p.mass l (p.light l) q) =
      (∑ q, d q * (p.split l).single q) +
        ∑ x, ∑ y, (d x + d y) * (p.split l).joint x y :=
  (p.split l).integrate _ _

/-- On each matched pair the light word has its prescribed full
frequency. The heavy word alone supplies the graph defect. -/
theorem paired_defect (l : L) (full : L → Label) (score : Atom m → Label → ℚ)
    (hf : full l = rawLabel p.second (p.light l)) (x y : Atom m) (hp : 0 < (p.split l).joint x y) :
    let defect := fun q : Atom m => score q (rawLabel p.second (wordCell p.second q.1)) -
      score q (full (p.choose q.1 q.2))
    defect x + defect y = score x (rawLabel p.second (p.heavy l)) - score x (full l) := by
  obtain ⟨hx,hy⟩ := p.joint_support hp
  simp only [wordCell_of hx.1, wordCell_of hy.1, hx.2, hy.2, hf, sub_self, add_zero]

end Inputs
end Levine.FiveHats.Paired
