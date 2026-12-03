import Levine.RankSevenTetrahedralRows
import Levine.RankSevenFrozen

/-! Opposite core edges coincide in the doubled-triangle realization.
The sum of their two slot functionals gives an explicit frequency in
the physical annihilator, including its seven upper coordinates. -/

namespace Levine.RankSeven.TetrahedralRows

open Anchor Quotient CutSpace QuotientBridge QuotientSymmetry RankEightIdentification SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open private opposite from Levine.RankEightRealization
open scoped BigOperators Classical

def frequency : Fin 16→Code := ![3,3,3,3,3,3,3,3,1026,14,6,520,6,10,6,10]

def markedEdge : Fin 16→Fin 16 := ![3,3,3,3,3,3,3,3,2,14,6,8,6,10,6,10]

theorem tagged : ∀ a : Fin 16,Ambient.syndrome (r:=7) (vector (frequency a))=markedEdge a := by decide

private def edgeForm (a : Fin 16) (v : Fin 6) : Module.Dual Bit Q :=
  ((LinearMap.proj (slot v) : (Point→Bit)→ₗ[Bit] Bit).comp (reorder (change (group a)))).comp
    (Ambient.packed 7 (row a).val)

private theorem opposite_form (a : Fin 16) :
    pairing (vector (frequency a))=edgeForm a 0+edgeForm a 5 := by
  have atBase : ∀ (a : Fin 16) (q : Fin 11),
      pairing (vector (frequency a)) (coordinate q)=(edgeForm a 0+edgeForm a 5) (coordinate q) := by decide +kernel
  apply LinearMap.ext
  intro z
  rw [←dual_ext (pairing (vector (frequency a))) z,←dual_ext (edgeForm a 0+edgeForm a 5) z]
  exact congrArg (fun w=>pairing w z) (funext (atBase a))

theorem opposite_present {n : ℕ} (d : Levine.Catalogue.Diagram n) (a : Fin 16)
    (placed : let L:=points (change (group a))
      RankEight.Packing.Placed .doubled (d.first ∘ L) (d.second ∘ L)) :
    vector (frequency a)∈orthogonal (Frozen.physical d (row a)) := by
  let L := points (change (group a))
  let I := d.first ∘ L
  let J := d.second ∘ L
  rw [mem_orthogonal]
  intro z hz
  obtain ⟨x,hx⟩ := hz
  have eq := opposite (RankEight.Packing.cut_colorable .doubled I J placed _ (LinearMap.mem_range_self _ x))
  rw [opposite_form,LinearMap.add_apply]
  change Ambient.packed 7 (row a).val z (L (slot 0))+Ambient.packed 7 (row a).val z (L (slot 5))=0
  rw [←hx]
  change cutMap I J x (slot 0)+cutMap I J x (slot 5)=0
  rw [eq]
  exact (by decide : ∀ t : Bit,t+t=0) _

end Levine.RankSeven.TetrahedralRows
