import Levine.FiveHatThirdFrame
import Levine.FiveHatSharedArrows

/-! The seven common physical arrows give a normalized six-slot
arrangement, with a dummy bit when both fifth hats coincide. -/

namespace Levine.FiveHats.Third.Mixed

open Anchor CutSpace FiniteGame Finset GraphRelabel Joint QuotientBridge QuotientSymmetry
open Distinct (Label)
open scoped BigOperators Classical

open private vertex_pair addOne_old addOne_other addOne_fifth from Levine.FiveHatUnionLayout
open private commonBit arrow_phase flipPair collapse collapse_place from Levine.FiveHatSharedArrows

private def fifth : Kind → Head := ![0,2,3,4,1,0,2,1,4,3,0,3,2,4]

private theorem seen_vertex : ∀ k i,i∈Third.vertices (shape k) (normal k) ↔ i≠fifth k := by decide +kernel

private theorem base_last : ∀ b : Roster.Base,(Roster.base b).frame.position (fifth (newKind b))=4 := by decide +kernel

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {k j : Kind}

theorem shared_layout (b : Roster.Base) (A : Seed hn g T y (newKind b)) (B : Seed hn g T z k) :
    ∃ (layout : Layout n) (fresh : Bool) (q : Head ≃ Head),
      (∀ i,layout.site ((Roster.base b).frame.place false i)=some (A.hats i)) ∧
      ∀ d : View,d.position=q → ∀ i,layout.site (d.place fresh i)=some (B.hats i) := by
  let i0 := fifth (newKind b)
  let j0 := fifth k
  have old := A.graph.same_hats B.graph
  change (Third.vertices (shape (newKind b)) (Triangle.oldNormal A.change)).map A.hats =
    (Third.vertices (shape k) (Triangle.oldNormal B.change)).map B.hats at old
  rw [A.old,B.old] at old
  have matchOld (j : Head) (h : j≠j0) : ∃ i,i≠i0 ∧ A.hats i=B.hats j := by
    have mem : B.hats j ∈ (Third.vertices (shape (newKind b)) (normal (newKind b))).map A.hats := by
      rw [old]
      exact mem_map.mpr ⟨j,(seen_vertex _ _).mpr h,rfl⟩
    obtain ⟨i,hi,eq⟩ := mem_map.mp mem
    exact ⟨i,(seen_vertex _ _).mp hi,eq⟩
  obtain ⟨v,sameFifth,same⟩ := vertex_pair A.hats B.hats i0 j0 matchOld
  let p := Equiv.ofBijective (Roster.base b).frame.position (base_registered b).2.2.2.2.1
  let q := v.trans p
  let e := p.symm.toEmbedding.trans A.hats
  let w := B.hats j0
  have plast : p i0=4 := base_last b
  have qlast : q j0=4 := by change p (v j0)=4;rw [sameFifth,plast]
  have put (i : Head) : e (p i)=A.hats i := by change A.hats (p.symm (p i))=_;rw [Equiv.symm_apply_apply]
  have inside (mem : w ∈ Set.range e) : w=e 4 := by
    obtain ⟨m,hm⟩ := mem
    have oldOrFifth : p.symm m=i0 := by
      by_contra h
      have hmem : w∈(Third.vertices (shape k) (normal k)).map B.hats := by
        rw [←old]
        exact mem_map.mpr ⟨p.symm m,(seen_vertex _ _).mpr h,hm⟩
      obtain ⟨l,hl,he⟩ := mem_map.mp hmem
      exact (seen_vertex _ _).mp hl (B.hats.injective he)
    have mm : m=4 := by rw [←plast,←oldOrFifth,p.apply_symm_apply]
    exact hm.symm.trans (congrArg e mm)
  let fresh := decide (w∉Set.range e)
  refine ⟨addOne e w,fresh,q,?_,?_⟩
  · intro i
    change (addOne e w).site (atPosition false (p i))=_
    rw [addOne_old,put]
  · intro d hd i
    change (addOne e w).site (atPosition fresh (d.position i))=_
    rw [hd]
    by_cases h : i=j0
    · subst i
      rw [qlast]
      exact addOne_fifth e w inside
    · have ne : q i≠4 := fun eq=>h (q.injective (eq.trans qlast.symm))
      rw [addOne_other _ _ _ ne]
      change some (e (p (v i)))=some (B.hats i)
      rw [put,same i h]

private theorem read_arrows (C : Seed hn g T y k) (frame : Fin 3 → Three) (pos : Head → Head)
    (rev : Bool) (shift : Fin 8) (p : Old.OldPoint) (layout : Layout n) (fresh : Bool)
    (nonzero : Old.formal (viewOfChange (second k) C.change frame pos rev shift).basis p ≠ 0)
    (place : ∀ j, layout.site ((viewOfChange (second k) C.change frame pos rev shift).place fresh j) = some (C.hats j)) :
    let d := viewOfChange (second k) C.change frame pos rev shift
    let reported := Roster.arrow ⟨k,d⟩ p
    let expected := flipPair (commonBit p rev shift) (OrderedChart.atWord hn g (T (blend p frame)))
    (layout.site (atPosition fresh reported.1),layout.site (atPosition fresh reported.2)) =
      (some expected.1,some expected.2) := by
  let d := viewOfChange (second k) C.change frame pos rev shift
  let v := formalSlot d.basis p
  let raw := Roster.rawEnds k d.basis p
  let original := OrderedChart.atWord hn g (T (blend p frame))
  let swap := C.change.swap (numbered v)
  let u := commonBit p rev shift
  let reported := Roster.arrow ⟨k,d⟩ p
  let phase := d.reverse.xor (SevenHat.oddDot (p.val+1) d.shift.val)
  have cp := direction_slot C.change (second k) frame pos rev shift p nonzero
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
    change (read (Roster.arrow ⟨k,d⟩ p).1,read (Roster.arrow ⟨k,d⟩ p).2) = _
    cases h : d.reverse.xor (SevenHat.oddDot (p.val+1) d.shift.val) <;>
      simp only [Roster.arrow,h,phase,Bool.false_eq_true,if_false,if_true,flipPair,site_at,raw]
  have sign : phase = swap.xor u := arrow_phase C.change (second k) frame pos rev shift p nonzero
  change (read reported.1,read reported.2) = (some (flipPair u original).1,some (flipPair u original).2)
  rw [report,ends,sign]
  cases swap <;> cases u <;> rfl

/-- The arrow-consistency hypothesis of the exact case enumeration is
forced by two actual graph realizations at the same physical anchor. -/
theorem shared_arrows (A : Seed hn g T y k) (B : Seed hn g T z j)
    (frame : Fin 3 → Three) (pa pb : Head → Head) (rev : Bool) (shift : Fin 8)
    (layout : Layout n) (fresh : Bool)
    (nzA : ∀ p, Old.formal (viewOfChange (second k) A.change frame pa rev shift).basis p ≠ 0)
    (nzB : ∀ p, Old.formal (viewOfChange (second j) B.change frame pb rev shift).basis p ≠ 0)
    (ha : ∀ i, layout.site ((viewOfChange (second k) A.change frame pa rev shift).place false i) = some (A.hats i))
    (hb : ∀ i, layout.site ((viewOfChange (second j) B.change frame pb rev shift).place fresh i) = some (B.hats i)) :
    Roster.SameArrows (chartSide B frame pb rev shift) (chartSide A frame pa rev shift) := by
  intro p
  have left := read_arrows A frame pa rev shift p layout false (nzA p) ha
  have right := read_arrows B frame pb rev shift p layout fresh (nzB p) hb
  let a := Roster.arrow (chartSide A frame pa rev shift) p
  let b := Roster.arrow (chartSide B frame pb rev shift) p
  have e1 : atPosition fresh b.1 = atPosition false a.1 := layout.unique _ _ _
    (congrArg Prod.fst right) (congrArg Prod.fst left)
  have e2 : atPosition fresh b.2 = atPosition false a.2 := layout.unique _ _ _
    (congrArg Prod.snd right) (congrArg Prod.snd left)
  apply Prod.ext
  · simpa only [collapse_place] using congrArg collapse e1
  · simpa only [collapse_place] using congrArg collapse e2

end Levine.FiveHats.Third.Mixed
