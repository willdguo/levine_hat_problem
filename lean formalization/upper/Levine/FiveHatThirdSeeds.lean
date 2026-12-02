import Levine.FiveHatThirdOldHats
import Levine.FiveHatThirdJoint
import Levine.FiveHatSeedCells

/-! A merged physical seed carries an edge placement, an old normal,
and the fifteen physical exterior inequalities. The same interface
covers the two original cycles and the additional graph. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint HiddenSigns
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators Classical

def oldKind (s : Bool) (a : Fin 5) : Kind := ⟨5*s.toNat+a.val,by cases s <;> simp <;> omega⟩
def newKind (b : Fin 4) : Kind := ⟨10+b.val,by omega⟩

theorem old_data : ∀ s a, older (oldKind s a)=true ∧ second (oldKind s a)=s ∧
    oldIndex (oldKind s a)=a := by decide +kernel

theorem new_data : ∀ b, older (newKind b)=false ∧ second (newKind b)=false := by decide +kernel

theorem new_merged (a : Third.Normal) (hp : (Third.pair a).isSome) : ∃ b, newIndex (newKind b)=a :=
  (by decide +kernel : ∀ a : Third.Normal, (Third.pair a).isSome → ∃ b, newIndex (newKind b)=a) a hp

structure Seed {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (k : Kind) where
  change : Change
  hats : Head ↪ Fin n
  placed : let i := OrderedChart.head hn g (extend T y)
           let j := OrderedChart.tail hn g (extend T y)
           Exclusions.Realizes (shape k) hats (change.head i j) (change.head j i)
  old : Triangle.oldNormal change=normal k
  high (t : Slot) : (16/5 : ℝ) ≤ 𝔼 x : Word n,
    (Exclusions.exterior (shape k) t (FiveHatAnchor.code (fun j => (x (hats j)).xor change.reverseAll))
      (siteCode change (extend T y) (g x)) : ℝ)

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s : Bool} {k : Kind}

def Seed.graph (A : Seed hn g T y k) : GraphChart hn g T y := ⟨shape k,A.change,A.hats,A.placed⟩

def Seed.fromCycle (C : CycleChart hn g T y s) (a : Fin 5) (o : Triangle.oldNormal C.change=Paired.mergedNormal a)
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y) :
    Seed hn g T y (oldKind s a) where
  change := C.change
  hats := C.hats
  placed := by simpa only [shape,(old_data s a).1,(old_data s a).2.1,↓reduceIte] using C.placed
  old := by simpa only [normal,(old_data s a).1,(old_data s a).2.2,↓reduceIte] using o
  high t := by
    have h := hy.le.trans ((C.rows hT).1 t)
    simpa only [shape,(old_data s a).1,(old_data s a).2.1,↓reduceIte,CycleChart.raw] using h

def Seed.fromThird (C : Third.Chart hn g T y) (b : Fin 4)
    (o : Triangle.oldNormal C.change=Third.normal (newIndex (newKind b)))
    (hT : Maximizes (halfRange hn g) T) (hy : 16/5 < exterior (halfRange hn g) T y) :
    Seed hn g T y (newKind b) where
  change := C.change
  hats := C.hats
  placed := by simpa only [shape,(new_data b).1,Bool.false_eq_true,if_false] using C.placed
  old := by simpa only [normal,(new_data b).1,Bool.false_eq_true,if_false] using o
  high t := by
    have h := hy.le.trans ((C.rows hT).1 t)
    simpa only [shape,(new_data b).1,Bool.false_eq_true,if_false,Third.Chart.raw] using h

noncomputable def Seed.word (A : Seed hn g T y k) (w : Word n) : FlipPattern :=
  FiveHatAnchor.code (fun i => (w (A.hats i)).xor A.change.reverseAll)

noncomputable def Seed.cell (A : Seed hn g T y k) (w : Word n) : Option Head := Mixed.cell k (A.word w)

noncomputable def Seed.key (A : Seed hn g T y k) (i : Head) : DistinctBins.Key :=
  DistinctBins.chartKey A.change (refs k i)

noncomputable def Seed.mass (A : Seed hn g T y k) (l : Fin n) (i : Head) : ℚ :=
  𝔼 w : Word n, if A.cell w=some i ∧ g w=l then (1:ℚ) else 0

/-- The root chart's common repeated frequency and unordered pair of
events are physical objects on the original finite hat stack. -/
structure Agreement {k j : Kind} (A : Seed hn g T y k) (B : Seed hn g T z j) where
  swap : Bool
  key : A.key (member k true)=B.key (member j true)
  cells : ∀ (w : Word n) (b : Bool), A.cell w=some (member k b) ↔ B.cell w=some (member j (b.xor swap))

theorem Agreement.mass {k j : Kind} {A : Seed hn g T y k} {B : Seed hn g T z j}
    (agreement : Agreement A B) (l : Fin n) (b : Bool) :
    A.mass l (member k b)=B.mass l (member j (b.xor agreement.swap)) := by
  unfold Seed.mass
  apply Finset.expect_congr rfl
  intro w _
  simp only [agreement.cells w b]

noncomputable def chartSide (A : Seed hn g T y k) (frame : Fin 3 → Three)
    (pos : Head → Head) (rev : Bool) (shift : Fin 8) : Side :=
  ⟨k,viewOfChange (second k) A.change frame pos rev shift⟩

theorem Seed.row_in_layout (A : Seed hn g T y k) (f : Fin 3 → Three)
    (p : Head → Head) (rev : Bool) (shift : Fin 8) (L : Layout n) (fresh : Bool)
    (place : ∀ i, L.site ((chartSide A f p rev shift).frame.place fresh i)=some (A.hats i))
    (v : Slot) : (16/5 : ℚ) ≤ ∑ x : Word 6, (1/64 : ℚ)*∑ h : Word n, (Fintype.card (Word n) : ℚ)⁻¹ *
      ((chartSide A f p rev shift).score fresh v x (siteCode A.change (extend T y) (g (L.sample rev x h))) : ℚ) := by
  let d := chartSide A f p rev shift
  let price := fun w : Word n => (Exclusions.exterior (shape k) v (A.word w) (siteCode A.change (extend T y) (g w)) : ℚ)
  have word (x h) : d.frame.word fresh x=A.word (L.sample rev x h) := by
    apply congrArg FiveHatAnchor.code
    funext j
    rw [L.sample_bit rev x h (d.frame.place fresh j) (A.hats j) (place j)]
    exact (by decide : ∀ b r z : Bool, b.xor (r.xor z) = (b.xor z).xor r) _ _ _
  change _ ≤ ∑ x : Word 6, (1/64 : ℚ)*∑ h : Word n, _*
    (Exclusions.exterior (shape k) v (d.frame.word fresh x) (siteCode A.change (extend T y) (g (L.sample rev x h))) : ℚ)
  have score (x h) : (Exclusions.exterior (shape k) v (d.frame.word fresh x)
      (siteCode A.change (extend T y) (g (L.sample rev x h))) : ℚ) = price (L.sample rev x h) := by
    rw [word x h]
  simp_rw [score]
  change _ ≤ ∑ x : Word 6, (1/64 : ℚ)*∑ h : Word n, _*price (L.sample rev x h)
  rw [L.average rev price]
  have hr : (((16/5 : ℚ) : ℝ)) ≤ ((𝔼 w : Word n,price w : ℚ) : ℝ) := by
    simp only [price,Seed.word,Fintype.expect_eq_sum_div_card,Rat.cast_div,Rat.cast_sum,Rat.cast_intCast,Rat.cast_natCast]
    push_cast
    simpa only [Fintype.expect_eq_sum_div_card] using A.high v
  exact Rat.cast_le.mp hr

theorem Seed.cell_in_layout (A : Seed hn g T y k) (f : Fin 3 → Three) (p : Head → Head)
    (rev : Bool) (shift : Fin 8) (L : Layout n) (fresh : Bool)
    (place : ∀ i, L.site ((chartSide A f p rev shift).frame.place fresh i)=some (A.hats i))
    (w : Word n) : Mixed.cell k ((chartSide A f p rev shift).frame.word fresh (L.project rev w)) = A.cell w := by
  let d := (chartSide A f p rev shift).frame
  have hi (i : Head) : ((L.project rev w) (d.place fresh i)).xor d.reverse = (w (A.hats i)).xor A.change.reverseAll := by
    simp only [Layout.project,show L.site (d.place fresh i)=some (A.hats i) from place i,Option.elim_some]
    change ((w _).xor rev).xor (A.change.reverseAll.xor rev) = _
    cases w (A.hats i) <;> cases rev <;> cases A.change.reverseAll <;> rfl
  exact congrArg (Mixed.cell k) (congrArg FiveHatAnchor.code (funext hi))

end Levine.FiveHats.Third.Mixed
