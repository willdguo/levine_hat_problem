import Levine.RankSevenPacked
import Levine.Quotient.CensusCosts

/-! The four-bit syndrome and seven-bit tail are the low and high
parts of the native eleven-bit frequency. Taking all XOR combinations
of the lifted basis gives exactly the physical annihilator. Each
branch of a search is therefore an ordinary list of eleven-bit words. -/

namespace Levine.RankSeven.Sections

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset
open RankEight.Fourier
open scoped Classical BigOperators

def word (s : Fin 16) (u : Fin 128) : Code := ⟨16*u.val+s.val,by omega⟩

theorem word_fields (s : Fin 16) (u : Fin 128) :
    vector (word s u)=Ambient.join (pointOfNat s.val) (GraphicMinor.Codes.vector (k:=7) u) := by
  funext j
  change (if (2^4*u.val+s.val).testBit j.val then (1:Bit) else 0)=_
  rw [Nat.testBit_two_pow_mul_add _ (show s.val<2^4 from s.isLt)]
  by_cases h:j.val<3
  · simp [Ambient.join,h,show j.val<4 by omega,pointOfNat]
  by_cases t:j.val=3
  · simp [Ambient.join,h,t,pointOfNat]
  · simp [Ambient.join,h,t,show ¬j.val<4 by omega,GraphicMinor.Codes.vector]

private theorem pairing_symm {d : ℕ} (a b : Cube d) : pairing a b=pairing b a := by
  simp [pairing,Quotient.dot,mul_comm]

theorem double_orthogonal {d : ℕ} (S : Submodule Bit (Cube d)) :
    orthogonal (orthogonal S)=S := by
  ext x
  rw [mem_orthogonal]
  constructor
  · intro zero
    apply (Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff S x).mp
    intro l hl
    let z : Cube d := dual.symm l
    have eq : pairing z=l := dual.apply_symm_apply _
    have hz : z∈orthogonal S := by change pairing z∈S.dualAnnihilator;rw [eq];exact hl
    rw [←eq,pairing_symm]
    exact zero z hz
  · intro hx z hz
    rw [pairing_symm]
    exact (mem_orthogonal S z).mp hz x hx

theorem orthogonal_words (G : SpaceCensus.Basis) (x : Q) :
    x∈orthogonal (decode G) ↔ ∀ w∈G,pairing (vector w) x=0 := by
  rw [mem_orthogonal,Ambient.decode_span]
  constructor
  · intro f w hw
    rw [pairing_symm]
    exact f _ (Submodule.subset_span ⟨w,hw,rfl⟩)
  · intro f
    have le : Submodule.span Bit {v | ∃ w∈G,vector w=v}≤LinearMap.ker (pairing x) := by
      apply Submodule.span_le.mpr
      rintro _ ⟨w,hw,rfl⟩
      exact (pairing_symm x (vector w)).trans (f w hw)
    exact fun z hz=>le hz

def generators (p : FourSubspaces.Index) (u : Fin 16→Fin 128) : SpaceCensus.Basis :=
  (FourSubspaces.basis p).map (fun s=>word s (u s))

theorem actual {n : ℕ} (i j : Point→Fin n) (k : Fin 37)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 k.val)) :
    let T := Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap i j))
    ∃ (p : FourSubspaces.Index) (u : Fin 16→Fin 128),
      orthogonal T=decode (generators p u) ∧
      ∀ z : Code,(Packed.members (generators p u)).testBit z.val=true ↔ vector z∈orthogonal T := by
  let T := Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap i j))
  obtain ⟨p,tail,h⟩ := Ambient.generator_tails i j image (Ambient.seven_rank k)
  let u (s : Fin 16) : Fin 128 := GraphicMinor.Codes.word (tail s)
  let G := generators p u
  have word_eq (s : Fin 16) :
      vector (word s (u s))=Ambient.join (pointOfNat s.val) (tail s) := by
    rw [word_fields,show GraphicMinor.Codes.vector (u s)=tail s from GraphicMinor.Codes.vector_word _]
  have eq : T=orthogonal (decode G) := by
    ext x
    rw [orthogonal_words]
    change (Ambient.packed 7 k.val x∈LinearMap.range (cutMap i j)) ↔ _
    rw [h]
    constructor
    · intro all z hz
      obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hz
      rw [word_eq];exact all s hs
    · intro all s hs
      rw [←word_eq]
      exact all _ (List.mem_map.mpr ⟨s,hs,rfl⟩)
  have full : orthogonal T=decode G := by rw [eq,double_orthogonal]
  refine ⟨p,u,full,fun z=>?_⟩
  rw [full,decode_mem,←Packed.members_bit]

/-- A pruning proof can eliminate all completions of a previous in one
step. Other branches split over all 128 tails of the next generator. -/
def Covered (P : SpaceCensus.Basis→Prop) (stop : SpaceCensus.Basis→List (Fin 16)→Prop) :
    SpaceCensus.Basis→List (Fin 16)→Prop
  | previous,[] => stop previous [] ∨ P previous
  | previous,s::ss => stop previous (s::ss) ∨ ∀ u : Fin 128,Covered P stop (previous++[word s u]) ss

theorem covers_every_completion (P : SpaceCensus.Basis→Prop)
    (stop : SpaceCensus.Basis→List (Fin 16)→Prop)
    (prune : ∀ previous ss,stop previous ss → ∀ u : Fin 16→Fin 128,
      P (previous++ss.map (fun s=>word s (u s))))
    (ss : List (Fin 16)) (previous : SpaceCensus.Basis) (ok : Covered P stop previous ss) :
    ∀ u : Fin 16→Fin 128,P (previous++ss.map (fun s=>word s (u s))) := by
  induction ss generalizing previous with
  | nil =>
    rcases ok with z|done
    · exact prune _ _ z
    · simpa using fun _ : Fin 16→Fin 128=>done
  | cons s ss ih =>
    rcases ok with z|more
    · exact prune _ _ z
    · intro u
      simpa using ih _ (more (u s)) u

end Levine.RankSeven.Sections
