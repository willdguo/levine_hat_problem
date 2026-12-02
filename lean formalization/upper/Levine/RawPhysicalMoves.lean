import Levine.CensusPruning
import Levine.GraphRankOneShapes

/-! Each surviving record in the original physical enumeration is a list
of distinct vertices' incidence masks and an orientation. To identify it
with a published record we check the endpoints of all fifteen arrows,
including their order, under an invertible change of coordinates. -/

namespace Levine.RawPhysical

open Anchor CutSpace GraphRelabel QuotientBridge Terminal
open private rename from Levine.CensusPruning

structure Move where
  turns : List (Fin 4)
  offset : Fin 16
  reverseAll : Bool
  hats : ℕ

def Move.name (a : Move) (i : ℕ) : ℕ := (a.hats >>> (4*i))%16

def Move.renameHat (a : Move) (n i : ℕ) : ℕ := if i<n then a.name i else 0

def Move.check (a : Move) (s t : Signature) : Bool :=
  let images := (List.range t.stars.length).map a.name
  images.all (fun k => k < s.stars.length) && decide images.Nodup &&
    (List.finRange 15).all (fun v =>
      let p := GraphRankOne.slotWord a.turns v
      let old := GraphRecord.ends s.orientation s.stars (p.val+1)
      let swap := SevenHat.oddDot a.offset.val (v.val+1) != a.reverseAll
      ((GraphRecord.ends t.orientation t.stars (v.val+1)).map (a.renameHat t.stars.length)) ==
        (if swap then old.reverse else old))

private theorem readOffset : ∀ (r : Fin 16) (v : Slot),
    member (pointOfNat r.val) (numbered v) = SevenHat.oddDot r.val (v.val+1) := by decide +kernel

def Move.reindex {a : Move} {s t : Signature} (ok : a.check s t=true) : CensusStars.Reindex s t := by
  obtain ⟨first,arrows⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨bounds,nd⟩ := Bool.and_eq_true_iff.mp first
  let names : Fin t.stars.length → ℕ := fun i => a.name i.val
  have tab : List.ofFn names=(List.range t.stars.length).map a.name := by
    rw [List.ofFn_eq_map,← List.map_coe_finRange t.stars.length,List.map_map]
    rfl
  have bounded (i : Fin t.stars.length) : names i < s.stars.length := by
    exact of_decide_eq_true (List.all_eq_true.mp bounds _ (List.mem_map_of_mem (List.mem_range.mpr i.isLt)))
  have inj : Function.Injective names := List.nodup_ofFn.mp (tab.symm ▸ of_decide_eq_true nd)
  let e : Fin t.stars.length ↪ Fin s.stars.length :=
    ⟨fun i => ⟨names i,bounded i⟩,fun _ _ h => inj (congrArg Fin.val h)⟩
  let c : Change := ⟨GraphRankOne.basisWord a.turns,pointOfNat a.offset.val,a.reverseAll⟩
  refine ⟨c,e,fun v => ?_⟩
  have renameEq : rename e = a.renameHat t.stars.length := by
    funext k
    by_cases h : k < t.stars.length <;> simp [rename,Move.renameHat,h,e,names]
  have pos : numbered.symm (QuotientSymmetry.points c.basis (numbered v)) =
      GraphRankOne.slotWord a.turns v := by
    rw [←GraphRankOne.slot_word a.turns v,Equiv.symm_apply_apply]
  have swap : c.swap (numbered v) = (SevenHat.oddDot a.offset.val (v.val+1) != a.reverseAll) := by
    simp only [c,Change.swap,readOffset]
  have q := beq_iff_eq.mp (List.all_eq_true.mp arrows v (List.mem_finRange v))
  simpa only [renameEq,pos,swap] using q

end Levine.RawPhysical
