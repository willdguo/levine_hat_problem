import Levine.RankSevenOneCore
import Levine.RankSevenFrozen

/-! Every realization of the eight marked slots repeats a pair among
its four axis edges. Their two equal incidence columns give a specific
nonzero frequency in the packed physical annihilator. -/

namespace Levine.RankSeven.OneCore

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset GraphReduction GraphicMinor
open RankEight.Fourier
open scoped BigOperators Classical

def left : Fin 6→Fin 15 := ![0,0,1,0,1,2]
def right : Fin 6→Fin 15 := ![1,2,2,3,3,3]
def tag : Fin 6→Fin 16 := ![3,5,6,9,10,12]

private theorem repeated (l : List ℕ) (h : l∈graphList) :
    ∃ t : Fin 6,∀ w∈l,w.testBit (left t).val=w.testBit (right t).val := by
  have check : graphList.all (fun g=>(List.finRange 6).any (fun t=>g.all (fun w=>
    w.testBit (left t).val == w.testBit (right t).val)))=true := by decide
  obtain ⟨t,_,chosen⟩ := List.any_eq_true.mp (List.all_eq_true.mp check _ h)
  exact ⟨t,fun w hw=>beq_iff_eq.mp (List.all_eq_true.mp chosen w hw)⟩

private theorem axis_fields (t : Fin 6) :
    pairing (Frozen.axis (tag t))=field (left t)+field (right t) := by
  have on_base : ∀ (e : Fin 6) (u : Fin 11),
      pairing (Frozen.axis (tag e)) (coordinate u)=(field (left e)+field (right e)) (coordinate u) := by decide +kernel
  apply LinearMap.ext
  intro z
  rw [←dual_ext (pairing (Frozen.axis (tag t))) z,←dual_ext (field (left t)+field (right t)) z]
  exact congrArg (fun c=>pairing c z) (funext (on_base t))

theorem axis_present {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 1)) :
    ∃ t : Fin 6,Frozen.axis (tag t)∈orthogonal (Frozen.physical d 1) := by
  obtain ⟨hats,_,hg,ends⟩ := physical_graphs d.first d.second d.distinct image
  obtain ⟨t,repeats⟩ := repeated _ hg
  let a := loc (left t)
  let b := loc (right t)
  have equalStar (h : Fin n) : cutMap d.first d.second (vertex h) a=cutMap d.first d.second (vertex h) b := by
    by_cases hm:h∈hats
    · have he := repeats _ (List.mem_map_of_mem hm)
      simp only [Cores.tagAt,encode_testBit] at he
      exact (by decide : ∀ a b : Bit,decide (a≠0)=decide (b≠0)→a=b) _ _ he
    · have a₁ : h≠d.first a := fun e=>hm (e ▸ (ends (left t)).1)
      have a₂ : h≠d.second a := fun e=>hm (e ▸ (ends (left t)).2)
      have b₁ : h≠d.first b := fun e=>hm (e ▸ (ends (right t)).1)
      have b₂ : h≠d.second b := fun e=>hm (e ▸ (ends (right t)).2)
      simp only [star_value,if_neg a₁,if_neg a₂,if_neg b₁,if_neg b₂]
  have equalCut (x : Observations n) : cutMap d.first d.second x a=cutMap d.first d.second x b := by
    rw [←sum_vertices x,map_sum]
    simp only [Finset.sum_apply,map_smul,Pi.smul_apply,equalStar]
  refine ⟨t,?_⟩
  change pairing (Frozen.axis (tag t))∈(Frozen.physical d 1).dualAnnihilator
  rw [Submodule.mem_dualAnnihilator]
  intro z hz
  obtain ⟨x,hx⟩ := hz
  change cutMap d.first d.second x=Ambient.packed 7 1 z at hx
  rw [axis_fields,LinearMap.add_apply]
  change Ambient.packed 7 1 z a+Ambient.packed 7 1 z b=0
  rw [←hx,equalCut]
  exact (by decide : ∀ u : Bit,u+u=0) _

end Levine.RankSeven.OneCore
