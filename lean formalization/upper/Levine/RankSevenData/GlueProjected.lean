import Levine.RankSevenData.GlueCatalogue
import Levine.RankSevenPacked

/-! The exterior projection is an ordinary binary subspace. Its lift into
the physical annihilator injects into the four-bit syndrome, and therefore
its roster has at most sixteen words. -/

namespace Levine.RankSeven.GlueProjected

open Anchor Quotient QuotientBridge RankEight.Fourier SpaceCensus Finset
open scoped BigOperators Classical
open private encode_lt from Levine.Quotient.RankOne

def cube (t : ℕ) (z : ℕ) : Cube t := fun j=>if z.testBit j.val then 1 else 0

theorem decode_encode {t : ℕ} (x : Cube t) : cube t (encode x)=x := by
  funext j
  simp only [cube,encode_testBit]
  rcases bit_cases (x j) with eq|eq <;> simp [eq]

theorem encode_injective (t : ℕ) : Function.Injective (encode (d:=t)) := by
  intro x y eq
  simpa only [decode_encode] using congrArg (cube t) eq

theorem catalogue {t : ℕ} (P : Submodule Bit (Cube t)) :
    ∃ L∈GlueCatalogue.roster t,L.Nodup ∧ ∀ u,u∈L ↔ ∃ x∈P,encode x=u := by
  apply GlueCatalogue.covers t (fun u=>∃ x∈P,encode x=u)
  · exact ⟨0,P.zero_mem,by simp [encode]⟩
  · rintro _ _ ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩
    exact ⟨x+y,P.add_mem hx hy,encode_add _ _⟩
  · rintro _ ⟨x,_,rfl⟩
    exact encode_lt x

theorem at_most_sixteen {t : ℕ} (P : Submodule Bit (Cube t)) (T : Submodule Bit Q)
    (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤) (f : Cube t→Q)
    (inside : ∀ x∈P,f x∈orthogonal T) (inj : Set.InjOn f P)
    (L : List ℕ) (nd : L.Nodup) (exact_ : ∀ u,u∈L ↔ ∃ x∈P,encode x=u) : L.length≤16 := by
  let toH (x : P) : orthogonal T := ⟨f x.val,inside _ x.property⟩
  have one : Function.Injective toH := by
    intro x y eq
    exact Subtype.ext (inj x.property y.property (congrArg Subtype.val eq))
  let route (x : P) := Ambient.syndrome (r:=7) (toH x).val
  have num := Fintype.card_le_of_injective route ((Ambient.syndrome_injective T cover).comp one)
  let enc (x : P) := encode x.val
  have uniq : Function.Injective enc := fun _ _ eq=>Subtype.ext (encode_injective t eq)
  have seq : univ.image enc=L.toFinset := by
    ext u
    simp only [mem_image,mem_univ,true_and,List.mem_toFinset,exact_]
    constructor
    · exact fun ⟨x,h⟩=>⟨x.val,x.property,h⟩
    · exact fun ⟨x,h,e⟩=>⟨⟨x,h⟩,e⟩
  have len := congrArg Finset.card seq
  simp only [card_image_of_injective _ uniq,card_univ,List.toFinset_card_of_nodup nd] at len
  rw [←len]
  simpa only [Fintype.card_fin] using num

end Levine.RankSeven.GlueProjected
