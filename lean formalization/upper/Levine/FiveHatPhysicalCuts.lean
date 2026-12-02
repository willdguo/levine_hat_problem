import Levine.FiveHatSharedRead
import Levine.FiveHatFirstPrices
import Levine.TriangleGeometry
import Levine.AnchorPriceRival
import Levine.Atlas

/-! The two cycle records in the terminal catalogue give physical
exterior inequalities in all fifteen directions. Their distinguished
old exterior is the least of the fifteen, including after a signed
change of graph coordinates. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset GraphRelabel QuotientBridge
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators Classical

def cycleShape (s : Bool) : Fin 3 := if s then 1 else 0

def cycleSignature (s : Bool) : Terminal.Signature := if s then
  ⟨257,[21765,6246,10945,24858,1720]⟩ else ⟨1,[21765,24718,10833,6370,1848]⟩

structure CycleChart {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y : Observations n) (s : Bool) where
  change : GraphRelabel.Change
  hats : Head ↪ Fin n
  placed : let i := OrderedChart.head hn g (extend T y)
           let j := OrderedChart.tail hn g (extend T y)
           Exclusions.Realizes (cycleShape s) hats (change.head i j) (change.head j i)

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y : Observations n} {s : Bool}

theorem CycleChart.of_occurs (o : OccursOnChart hn g T y (cycleSignature s)) :
    Nonempty (CycleChart hn g T y s) := by
  obtain ⟨c,f,inj,edge⟩ := o
  have small (i : Head) : i.val ∈ {k | k < (cycleSignature s).stars.length} := by
    cases s <;> exact i.isLt
  let e : Head ↪ Fin n := ⟨fun k => f k.val,fun i j h => Fin.ext (inj (small i) (small j) h)⟩
  have literal : ∀ s (v : Slot), GraphRecord.ends (cycleSignature s).orientation
      (cycleSignature s).stars (v.val+1) = [(Exclusions.edge (cycleShape s) v).1.val,
        (Exclusions.edge (cycleShape s) v).2.val] := by decide +kernel
  refine ⟨⟨c,e,fun v => ?_⟩⟩
  have h := edge v
  rw [literal] at h
  simp only [List.map_cons,List.map_nil,List.cons.injEq,and_true] at h
  exact ⟨h.1.symm,h.2.symm⟩

private theorem row_expect (s : Bool) (e : Head ↪ Fin n) {i j : Point → Fin n}
    (placed : Exclusions.Realizes (cycleShape s) e i j) (f : Word n → Four →ₗ[Bit] Bit) (t : Slot) :
    rowMean i j f (numbered t) = 𝔼 x : Word n,
      (Exclusions.exterior (cycleShape s) t (FiveHatAnchor.code (fun k => x (e k)))
        (SevenPhysical.label (f x)) : ℝ) := by
  have inside : ∀ t v : Slot, SevenHat.oddDot (t.val+1) (v.val+1) =
      member (numbered t).1 (numbered v) := by decide +kernel
  have hc (x : Word n) (v : Slot) :
      (Exclusions.bit (FiveHatAnchor.code (fun k => x (e k))) (Exclusions.edge (cycleShape s) v).1 -
        Exclusions.bit (FiveHatAnchor.code (fun k => x (e k))) (Exclusions.edge (cycleShape s) v).2) *
        Exclusions.phase (SevenPhysical.label (f x)) v = value i j f x (numbered v) := by
    change (FiveHatAnchor.bit _ _ - FiveHatAnchor.bit _ _) * _ = _
    simp only [Exclusions.phase, value, FiveHatAnchor.bit_code, SevenPhysical.label_sign,
      (placed v).1, (placed v).2]
  rw [Fintype.expect_eq_sum_div_card,rowMean]
  congr 1
  simp only [rowSum,Exclusions.exterior,inside,hc,← Int.cast_sum]
  rw [← numbered.sum_comp (fun v => if member (numbered t).val v then ∑ x,value i j f x v else 0)]
  rw [Finset.sum_comm (f:=fun (x : Word n) (v : Slot) => _)]
  congr 1
  apply Finset.sum_congr rfl
  intro v _
  split <;> simp_all

noncomputable def CycleChart.raw (C : CycleChart hn g T y s) (t : Slot) (x : Word n) : ℤ :=
  Exclusions.exterior (cycleShape s) t
    (FiveHatAnchor.code (fun i => (x (C.hats i)).xor C.change.reverseAll))
    (siteCode C.change (extend T y) (g x))

private theorem CycleChart.changed_row (C : CycleChart hn g T y s) (t : Slot) :
    let S := extend T y
    let i := OrderedChart.head hn g S
    let j := OrderedChart.tail hn g S
    let f := fun x => selectedLabel S (g x)
    rowMean (C.change.head i j) (C.change.head j i) (C.change.selector f) (numbered t) =
      𝔼 x : Word n, (C.raw t x : ℝ) := by
  dsimp only
  let f := fun x => selectedLabel (extend T y) (g x)
  let z := fun x : Word n => (Exclusions.exterior (cycleShape s) t
    (FiveHatAnchor.code (fun i => x (C.hats i))) (SevenPhysical.label (C.change.selector f x)) : ℝ)
  have r := row_expect s C.hats C.placed (C.change.selector f) t
  change _ = 𝔼 x : Word n, z x at r
  rw [← AnchorPrice.word_expect C.change z] at r
  apply r.trans
  apply Finset.expect_congr rfl
  intro x _
  have inv : C.change.word (C.change.word x) = x := by
    cases h : C.change.reverseAll <;> simp [Change.word,h]
  have hat : (fun i => C.change.word x (C.hats i)) = fun i => (x (C.hats i)).xor C.change.reverseAll := by
    funext i
    cases h : C.change.reverseAll <;> simp [Change.word,h,FiniteGame.flip]
  simp only [z,Change.selector,inv,hat,CycleChart.raw,siteCode,f]

/-- Each of the fifteen physical expectations dominates the old exterior,
and its own old normal attains equality. -/
theorem CycleChart.rows (C : CycleChart hn g T y s) (hT : Maximizes (halfRange hn g) T) :
    (∀ t, exterior (halfRange hn g) T y ≤ 𝔼 x : Word n, (C.raw t x : ℝ)) ∧
      (𝔼 x : Word n, (C.raw (Triangle.oldSlot C.change) x : ℝ)) = exterior (halfRange hn g) T y := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let f := fun x => selectedLabel S (g x)
  have h := bounds_change C.change i j f (physical_bounds hn g hT y i j f (OrderedChart.range_eq hn g S)).1
  exact ⟨fun t => (h (numbered t)).trans_eq (C.changed_row t),
    (C.changed_row _).symm.trans (Triangle.changed_old_mean hn g T y _)⟩

/-- Exclude the five designated normals on each of the two cycle
records using the changed physical chart. -/
private theorem CycleChart.not_rejected (C : CycleChart hn g T y s) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) (k : Fin 16)
    (hs : Exclusions.shape k = cycleShape s) (ha : Exclusions.anchor k = Triangle.oldSlot C.change) : False := by
  let S := extend T y
  let i := OrderedChart.head hn g S
  let j := OrderedChart.tail hn g S
  let c := C.change
  let f := c.selector fun x => selectedLabel S (g x)
  let a := fun t => Exclusions.actualCut (c.head i j) (c.head j i) f t
  have he (t : Slot) : (a t : ℝ) = 𝔼 x : Word n, (C.raw t x : ℝ) := by
    have eq : (a t : ℝ) = rowMean (c.head i j) (c.head j i) f (numbered t) := by
      change (((rowSum (c.head i j) (c.head j i) f (numbered t) : ℚ) / wordCount n : ℚ) : ℝ) = _
      simp only [Rat.cast_div, Rat.cast_intCast, Rat.cast_natCast, rowMean]
    exact eq.trans (C.changed_row t)
  obtain ⟨lower,atOld⟩ := C.rows hT
  have hmin (t : Slot) : a (Exclusions.anchor k) ≤ a t := by
    have hh : (a (Exclusions.anchor k) : ℝ) ≤ (a t : ℝ) := by
      rw [he,he,ha,atOld]
      exact lower t
    exact_mod_cast hh
  obtain ⟨t,ht⟩ := Exclusions.exists_low_physical_cut k C.hats (i := c.head i j) (j := c.head j i)
    (by rw [hs]; exact C.placed) f hmin
  change a t < 16/5 at ht
  have htr : (a t : ℝ) < ((16/5 : ℚ) : ℝ) := Rat.cast_lt.mpr ht
  rw [he] at htr
  norm_num at htr
  exact (not_lt_of_ge (lower t)) (htr.trans hy)

/-- For every high physical cycle the old normal is in exactly the
surviving lists used by the merged and distinct local estimates. -/
theorem CycleChart.normal_cases (C : CycleChart hn g T y s) (hT : Maximizes (halfRange hn g) T)
    (hy : 16/5 < exterior (halfRange hn g) T y) :
    (∃ a, Triangle.oldNormal C.change = Paired.mergedNormal a) ∨
      ∃ a, Triangle.oldNormal C.change = if s then Distinct.fiveNormal a else FirstCycle.normal a := by
  have table : ∀ (s : Bool) (t : Slot),
      (∃ k : Fin 16, Exclusions.shape k = cycleShape s ∧ Exclusions.anchor k = t) ∨
      (∃ a, Triangle.Price.normal t = Paired.mergedNormal a) ∨
      ∃ a, Triangle.Price.normal t = if s then Distinct.fiveNormal a else FirstCycle.normal a := by decide +kernel
  rcases table s (Triangle.oldSlot C.change) with ⟨k,hs,ha⟩ | h
  · exact (C.not_rejected hT hy k hs ha).elim
  · rwa [Triangle.oldSlot_normal] at h

end Levine.FiveHats.Joint
