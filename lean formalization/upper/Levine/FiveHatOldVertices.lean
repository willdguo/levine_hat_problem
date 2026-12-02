import Levine.FiveHatPairedPhysical

/-! A merged and a distinct cyclic seed cannot share the seven old
physical arrows. Their old arrows use four and five hats respectively. -/

namespace Levine.FiveHats

open Finset
open Distinct (Label)
open Exclusions (Slot)

def oldVertices (second : Bool) (normal : Label) : Finset Head :=
  univ.filter fun i => ∃ v : Slot, SevenHat.oddDot normal.val (v.val+1) = false ∧
    ((Exclusions.edge (if second then 1 else 0) v).1 = i ∨
     (Exclusions.edge (if second then 1 else 0) v).2 = i)

def distinctNormal (second : Bool) (a : Fin 5) : Label :=
  if second then Distinct.fiveNormal a else FirstCycle.normal a

theorem four_old_vertices : ∀ s a, (oldVertices s (Paired.mergedNormal a)).card = 4 := by decide +kernel
theorem five_old_vertices : ∀ s a, (oldVertices s (distinctNormal s a)).card = 5 := by decide +kernel

/-- The physical images cannot be the endpoint set of the same
seven arrows, with arbitrary injective choices of the five graph hats. -/
theorem old_vertices_separate {I : Type*} (e f : Head ↪ I) (s t : Bool) (a b : Fin 5) :
    (oldVertices s (Paired.mergedNormal a)).map e ≠ (oldVertices t (distinctNormal t b)).map f := by
  intro h
  have n := congrArg Finset.card h
  norm_num [four_old_vertices, five_old_vertices] at n

end Levine.FiveHats
