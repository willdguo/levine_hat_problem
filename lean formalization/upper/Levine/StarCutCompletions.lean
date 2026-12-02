import Levine.RankSevenStars
import Levine.FourCutLifts
import Levine.Quotient.Symmetry
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition

/-! Choose actual hats whose vertex stars form a basis after passing
to the quotient by the four formal characters. The chosen stars and
the characters already in the cut space then generate every physical
cut. There are only 67 possible subspaces of the four characters,
regardless of the dimension of the quotient. -/

namespace Levine.StarCutCompletions

open Anchor CutSpace QuotientBridge FourSubspaces GraphReduction
open private point_xor from Levine.FourSubspaces
open scoped Classical BigOperators

abbrev Edges := Point → Bit
abbrev Cuts := Submodule Bit Edges

def character (s : FourSubspaces.Code) : Edges := FourSubspaces.simplex (pointOfNat s.val)

private theorem character_zero : character 0=0 := by
  change FourSubspaces.simplex (pointOfNat 0)=0
  rw [show pointOfNat 0=0 by decide,map_zero]

private theorem character_add (s t : FourSubspaces.Code) : character (xor s t)=character s+character t := by
  simp only [character,point_xor,map_add]

theorem kernel_rep (c : Edges) (zero : coordinates c=0) : ∃ s,character s=c := by
  obtain ⟨s,hs⟩ := (by decide : ∀ t : Four,∃ s : Fin 16,pointOfNat s.val=t) (axisValues c)
  refine ⟨s,?_⟩
  funext v
  have h := zeroSection_coordinates c v
  have e : zeroSection 0 v=0 := by cases z : freeIndex v <;> simp [zeroSection,z]
  rw [zero,e] at h
  change dot (pointOfNat s.val) v.val=c v
  rw [hs]
  exact (by decide : ∀ a b : Bit,0=a+b → b=a) _ _ h

/-- Once the chosen physical stars span the prescribed quotient, a
single four-bit subspace describes all the remaining cuts at once. -/
theorem completions (H S : Cuts) (contains : H≤S)
    (whole : H.map coordinates=S.map coordinates) :
    ∃ p : FourSubspaces.Index,∀ x : Edges,x∈S ↔
      ∃ h∈H,∃ a : FourSubspaces.Code,has p a=true ∧ h+character a=x := by
  let inCut (s : FourSubspaces.Code) := character s∈S
  obtain ⟨p,hp⟩ := covers_closed inCut (by change character 0∈S; rw [character_zero]; exact S.zero_mem)
    (fun s t hs ht => by change character (xor s t)∈S; rw [character_add]; exact S.add_mem hs ht)
  refine ⟨p,fun x => ⟨fun hx => ?_,?_⟩⟩
  · have image : coordinates x∈H.map coordinates := whole.symm ▸ (Submodule.mem_map_of_mem hx)
    obtain ⟨h,hh,same⟩ := image
    have zero : coordinates (x-h)=0 := by rw [map_sub,same,sub_self]
    obtain ⟨s,hs⟩ := kernel_rep (x-h) zero
    have mem : inCut s := by change character s∈S; rw [hs]; exact S.sub_mem hx (contains hh)
    exact ⟨h,hh,s,(hp s).mpr mem,by rw [hs]; abel⟩
  · rintro ⟨h,hh,s,hs,rfl⟩
    exact S.add_mem (contains hh) ((hp s).mp hs)

/-- A quotient basis can be chosen among the actual vertex stars,
including when some distinct hats have identical stars. -/
theorem physical_basis {n : ℕ} (i j : Point → Fin n) :
    let S := LinearMap.range (cutMap i j)
    let W := LinearMap.range (projected i j)
    ∃ (t : Finset Coordinates) (hat : t → Fin n),
      t.card=Module.finrank Bit W ∧
      (∀ a : t,projected i j (vertex (hat a))=a.val) ∧
      LinearIndepOn Bit id (t : Set Coordinates) ∧
      let H := Submodule.span Bit (Set.range (fun a : t => cutMap i j (vertex (hat a))))
      H≤S ∧ H.map coordinates=W := by
  classical
  let A := Set.range (fun k : Fin n => projected i j (vertex k))
  have image : LinearMap.range (projected i j)=Submodule.span Bit A := range_vertices _
  obtain ⟨t,sub,card,span,indep⟩ := Submodule.exists_finset_span_eq_linearIndepOn Bit A
  choose hat read using fun a : t => sub a.property
  refine ⟨t,hat,by rw [image]; exact card,read,indep,?_,?_⟩
  · apply Submodule.span_le.mpr
    rintro _ ⟨a,rfl⟩
    exact LinearMap.mem_range_self _ _
  · rw [Submodule.map_span]
    have sets : coordinates '' Set.range (fun a : t => cutMap i j (vertex (hat a)))=(t : Set Coordinates) := by
      ext w
      constructor
      · rintro ⟨_,⟨a,rfl⟩,rfl⟩
        change projected i j (vertex (hat a))∈t
        have eq : projected i j (vertex (hat a))=a.val := read a
        exact Eq.mp (congrArg (fun q : Coordinates => q∈t) eq.symm) a.property
      · intro hw
        let a : t := ⟨w,hw⟩
        exact ⟨_,⟨a,rfl⟩,read a⟩
    rw [sets,span,image]

end Levine.StarCutCompletions
