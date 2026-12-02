import Levine.FiveHatUnionLayout
import Levine.FiveHatChangeBasis

/-! Undo the two signed coordinate changes on an old arrow. Their
physical maximizing and minimizing hats are chosen at the same
anchor observation. The normalized views therefore report identical
ordered endpoints, including all Walsh and global reversals. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset GraphRelabel QuotientBridge QuotientSymmetry
open Distinct (Label)
open scoped BigOperators Classical

private def bits3 (f : Fin 3 → Bit) : ℕ :=
  (decide (f 0 ≠ 0)).toNat + 2*(decide (f 1 ≠ 0)).toNat + 4*(decide (f 2 ≠ 0)).toNat

private theorem parity : ∀ (p : Old.OldPoint) (f : Fin 3 → Bit) (r : Fin 8),
    SevenHat.oddDot (p.val+1) (bits3 f ^^^ r.val) =
      (decide (blend p f ≠ 0)).xor (SevenHat.oddDot (p.val+1) r.val) := by decide +kernel

private def commonBit (p : Old.OldPoint) (rev : Bool) (s : Fin 8) : Bool :=
  rev.xor (SevenHat.oddDot (p.val+1) s.val)

private theorem arrow_phase (c : Change) (s : Bool) (frame : Fin 3 → Three) (pos : Head → Head)
    (rev : Bool) (shift : Fin 8) (p : Old.OldPoint) :
    let d := viewOfChange s c frame pos rev shift
    Old.formal d.basis p ≠ 0 → d.reverse.xor (SevenHat.oddDot (p.val+1) d.shift.val) =
      (c.swap (numbered (formalSlot d.basis p))).xor (commonBit p rev shift) := by
  intro d h
  let f := fun i => linear c.offset (origin c frame i)
  let L := (linear c.offset).comp (c.basis.symm.toLinearMap.comp (LinearMap.inl Bit Three Bit))
  have lin : linear c.offset (c.basis.symm (blend p frame,0)) = blend p f := map_blend L p frame
  have mem : member c.offset (numbered (formalSlot d.basis p)) = decide (blend p f ≠ 0) := by
    have point := (slot_formal d.basis p h).trans (formal_direction c s frame pos rev shift p)
    exact congrArg (fun x : Bit => decide (x ≠ 0)) ((congrArg (linear c.offset) point).trans lin)
  have code : SevenHat.oddDot (p.val+1) d.shift.val =
      (decide (blend p f ≠ 0)).xor (SevenHat.oddDot (p.val+1) shift.val) := parity p f shift
  change (c.reverseAll.xor rev).xor _ = (member c.offset (numbered (formalSlot d.basis p)) != c.reverseAll).xor _
  rw [code,mem]
  exact (by decide : ∀ a b c d : Bool, (a.xor b).xor (c.xor d) = (c != a).xor (b.xor d)) _ _ _ _

private def flipPair {X : Type*} (b : Bool) (v : X × X) : X × X := if b then (v.2,v.1) else v

private def collapse (v : Vertex) : Head := ⟨min v.val 4,by omega⟩
private theorem collapse_place : ∀ (fresh : Bool) (i : Head), collapse (atPosition fresh i) = i := by decide

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

private theorem read_arrows (C : CycleChart hn g T y s) (frame : Fin 3 → Three) (pos : Head → Head)
    (rev : Bool) (shift : Fin 8) (p : Old.OldPoint) (layout : Layout n) (fresh : Bool)
    (nonzero : Old.formal (viewOfChange s C.change frame pos rev shift).basis p ≠ 0)
    (place : ∀ j, layout.site ((viewOfChange s C.change frame pos rev shift).place fresh j) = some (C.hats j)) :
    let d := viewOfChange s C.change frame pos rev shift
    let reported := Old.arrow d p
    let expected := flipPair (commonBit p rev shift) (OrderedChart.atWord hn g (T (blend p frame)))
    (layout.site (atPosition fresh reported.1),layout.site (atPosition fresh reported.2)) =
      (some expected.1,some expected.2) := by
  let d := viewOfChange s C.change frame pos rev shift
  let v := formalSlot d.basis p
  let raw := Old.rawEnds d.second d.basis p
  let original := OrderedChart.atWord hn g (T (blend p frame))
  let swap := C.change.swap (numbered v)
  let u := commonBit p rev shift
  let reported := Old.arrow d p
  let phase := d.reverse.xor (SevenHat.oddDot (p.val+1) d.shift.val)
  have cp := direction_slot C.change s frame pos rev shift p nonzero
  have obs : extend T y (points C.change.basis (numbered v)).val = T (blend p frame) := by
    rw [cp]
    simp [extend]
  have a : (if swap then original.2 else original.1) = C.hats raw.1 := by
    simpa only [Change.head,OrderedChart.head,OrderedChart.tail,obs] using (C.placed v).1
  have b : (if swap then original.1 else original.2) = C.hats raw.2 := by
    simpa only [Change.head,OrderedChart.head,OrderedChart.tail,obs] using (C.placed v).2
  have ends : (some (C.hats raw.1),some (C.hats raw.2)) = flipPair swap (some original.1,some original.2) := by
    cases h : swap <;> simp only [h,Bool.false_eq_true,if_false,if_true,flipPair] at a b ⊢ <;>
      exact Prod.ext (congrArg some a.symm) (congrArg some b.symm)
  let read := fun j => layout.site (atPosition fresh j)
  have site_at (j : Head) : read (d.position j) = some (C.hats j) := place j
  have report : (read reported.1,read reported.2) = flipPair phase (some (C.hats raw.1),some (C.hats raw.2)) := by
    change (read (Old.arrow d p).1,read (Old.arrow d p).2) = _
    cases h : d.reverse.xor (SevenHat.oddDot (p.val+1) d.shift.val) <;>
      simp only [Old.arrow,h,phase,Bool.false_eq_true,if_false,if_true,flipPair,site_at,raw]
  have sign : phase = swap.xor u := arrow_phase C.change s frame pos rev shift p nonzero
  change (read reported.1,read reported.2) = (some (flipPair u original).1,some (flipPair u original).2)
  rw [report,ends,sign]
  cases swap <;> cases u <;> rfl

/-- The arrow-consistency hypothesis of the exact case enumeration is
forced by two actual graph realizations at the same physical anchor. -/
theorem same_physical_arrows (A : CycleChart hn g T y s) (B : CycleChart hn g T z t)
    (frame : Fin 3 → Three) (pa pb : Head → Head) (rev : Bool) (shift : Fin 8)
    (layout : Layout n) (fresh : Bool)
    (nzA : ∀ p, Old.formal (viewOfChange s A.change frame pa rev shift).basis p ≠ 0)
    (nzB : ∀ p, Old.formal (viewOfChange t B.change frame pb rev shift).basis p ≠ 0)
    (ha : ∀ i, layout.site ((viewOfChange s A.change frame pa rev shift).place false i) = some (A.hats i))
    (hb : ∀ i, layout.site ((viewOfChange t B.change frame pb rev shift).place fresh i) = some (B.hats i)) :
    Old.SameArrows (viewOfChange t B.change frame pb rev shift) (viewOfChange s A.change frame pa rev shift) := by
  intro p
  have left := read_arrows A frame pa rev shift p layout false (nzA p) ha
  have right := read_arrows B frame pb rev shift p layout fresh (nzB p) hb
  let a := Old.arrow (viewOfChange s A.change frame pa rev shift) p
  let b := Old.arrow (viewOfChange t B.change frame pb rev shift) p
  have e1 : atPosition fresh b.1 = atPosition false a.1 := layout.unique _ _ _
    (congrArg Prod.fst right) (congrArg Prod.fst left)
  have e2 : atPosition fresh b.2 = atPosition false a.2 := layout.unique _ _ _
    (congrArg Prod.snd right) (congrArg Prod.snd left)
  apply Prod.ext
  · simpa only [collapse_place] using congrArg collapse e1
  · simpa only [collapse_place] using congrArg collapse e2

end Levine.FiveHats.Joint
