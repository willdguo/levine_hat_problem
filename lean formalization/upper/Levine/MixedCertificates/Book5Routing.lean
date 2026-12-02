import Levine.MixedCertificates.Book5Normal0
import Levine.MixedCertificates.Book5Normal6
import Levine.MixedCertificates.Book5Normal7
import Levine.MixedCertificates.Book5Normal13

namespace Levine.Mixed.BasisFilter.Book5Routing

def groups : List Group := [Book5Normal0.groups,Book5Normal6.groups,Book5Normal7.groups,Book5Normal13.groups].flatten

def layouts : List Layout := groups.flatMap Prod.snd

theorem count : layouts.length=3528 := by decide +kernel

private theorem oldNormals : ∀ k l,(5,k,l)∈CoreGeometry.possible → k=0 ∨ k=6 ∨ k=7 ∨ k=13 := by decide +kernel

theorem all_prices (prices : ∀ v∈layouts,v.failsJoint) : PriceAll 5 := by
  intro k l pair
  have sub (gs : List Group) (h : gs∈[Book5Normal0.groups,Book5Normal6.groups,Book5Normal7.groups,Book5Normal13.groups]) : ∀ v∈gs.flatMap Prod.snd,v.failsJoint := by
    intro v hv
    obtain ⟨g,hg,mem⟩ := List.mem_flatMap.mp hv
    exact prices v (List.mem_flatMap.mpr ⟨g,List.mem_flatten.mpr ⟨gs,h,hg⟩,mem⟩)
  rcases oldNormals k l pair with rfl|rfl|rfl|rfl
  · exact Book5Normal0.covers_all (sub _ (by simp)) l pair
  · exact Book5Normal6.covers_all (sub _ (by simp)) l pair
  · exact Book5Normal7.covers_all (sub _ (by simp)) l pair
  · exact Book5Normal13.covers_all (sub _ (by simp)) l pair

end Levine.Mixed.BasisFilter.Book5Routing
