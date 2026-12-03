import Levine.RankSevenSections
import Levine.RankSevenSpectrum

/-! Knowing a collection of frequencies in the physical annihilator
bounds each remaining coset as a unit. Translation permutes the actual
annihilator, so averaging these coset bounds produces its exact Fourier
sum on the left. The next branch may use any syndrome in the specified
image, even if a different syndrome gives a shorter search. -/

namespace Levine.RankSeven.Cosets

open Anchor Quotient QuotientBridge FiniteGame SpaceCensus Finset
open RankEight.Fourier GraphicMinor
open scoped BigOperators Classical

theorem sum_translates (H : Submodule Bit Q) (K : Finset Q) (inside : ∀ u∈K,u∈H) (f : Q→ℤ) :
    (∑ z : H,∑ u∈K,f (z.val+u))=(K.card:ℤ)*∑ z : H,f z.val := by
  classical
  rw [sum_comm]
  calc
    _ = ∑ _u∈K,∑ z : H,f z.val := by
      apply sum_congr rfl
      intro u hu
      let a : H := ⟨u,inside u hu⟩
      exact Equiv.sum_comp (Equiv.addRight a) (fun z : H=>f z.val)
    _ = _ := by simp

def Eligible (K : Finset Q) (allowed : Q→Prop) (s : Fin 16) (z : Q) : Prop :=
  Ambient.syndrome (r:=7) z=s ∧ (∀ u∈K,allowed (z+u)) ∧
    ∀ u∈K,Ambient.syndrome (r:=7) u=s → z=u

theorem eligible (T : Submodule Bit Q) (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (K : Finset Q) (inside : ∀ u∈K,u∈orthogonal T)
    (allowed : Q→Prop) (valid : ∀ z∈orthogonal T,allowed z) (z : orthogonal T) :
    Eligible K allowed (Ambient.syndrome (r:=7) z.val) z.val := by
  refine ⟨rfl,fun u hu=>valid _ ((orthogonal T).add_mem z.property (inside _ hu)),?_⟩
  intro u hu same
  have eq : (⟨u,inside _ hu⟩ : orthogonal T)=z := Ambient.syndrome_injective T cover same
  exact (congrArg Subtype.val eq).symm

theorem word_exists (z : Q) : ∃ u : Fin 128,
    vector (Sections.word (Ambient.syndrome (r:=7) z) u)=z := by
  refine ⟨Codes.word (Ambient.tail (r:=7) z),?_⟩
  rw [Sections.word_fields,Codes.vector_word]
  change Ambient.join (pointOfNat (Ambient.fourCode (Ambient.low (r:=7) z)).val) (Ambient.tail (r:=7) z)=z
  rw [Ambient.point_code,Ambient.join_parts]

theorem select (T : Submodule Bit Q) (p : FourSubspaces.Index) (row : Spectrum.imageEq T p)
    (s : Fin 16) (mem : s∈Spectrum.syndromes p) :
    ∃ u : Fin 128, vector (Sections.word s u)∈orthogonal T := by
  change univ.image (fun z:orthogonal T=>Ambient.syndrome (r:=7) z.val)=_ at row
  rw [←row] at mem
  obtain ⟨z,_,hz⟩ := mem_image.mp mem
  obtain ⟨u,eq⟩ := word_exists z.val
  refine ⟨u,?_⟩
  rw [←hz,eq]
  exact z.property

theorem upper (T : Submodule Bit Q) (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (p : FourSubspaces.Index) (row : Spectrum.imageEq T p)
    (K : Finset Q) (inside : ∀ u∈K,u∈orthogonal T)
    (allowed : Q→Prop) (valid : ∀ z∈orthogonal T,allowed z)
    (f : Q→ℤ) (ceil : Fin 16→ℤ)
    (certificate : ∀ s∈Spectrum.syndromes p,∀ u : Fin 128,
      let z := vector (Sections.word s u)
      Eligible K allowed s z → ∑ v∈K,f (z+v)≤ceil s) :
    (K.card:ℤ)*(∑ z : orthogonal T,f z.val)≤∑ s∈Spectrum.syndromes p,ceil s := by
  let tag := Ambient.syndrome (r:=7)
  change univ.image (fun z:orthogonal T=>tag z.val)=_ at row
  have sMem (z : orthogonal T) : tag z.val∈Spectrum.syndromes p := by
    rw [←row];exact mem_image.mpr ⟨z,mem_univ _,rfl⟩
  have each (z : orthogonal T) : ∑ v∈K,f (z.val+v)≤ceil (tag z.val) := by
    obtain ⟨u,eq⟩ := word_exists z.val
    have c := certificate (tag z.val) (sMem z) u
    dsimp only at c
    rw [eq] at c
    exact c (eligible T cover K inside allowed valid z)
  rw [←sum_translates _ K inside f,←row,sum_image (fun _ _ _ _ e=>Ambient.syndrome_injective T cover e)]
  exact sum_le_sum fun z _=>each z

end Levine.RankSeven.Cosets
