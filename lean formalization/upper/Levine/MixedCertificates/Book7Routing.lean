import Levine.MixedCertificates.Book7Normal0
import Levine.MixedCertificates.Book7Normal6
import Levine.MixedCertificates.Book7Normal7
import Levine.MixedCertificates.Book7Normal13

namespace Levine.Mixed.BasisFilter.Book7Routing

def groups : List Group := [Book7Normal0.groups,Book7Normal6.groups,Book7Normal7.groups,Book7Normal13.groups].flatten

def layouts : List Layout := groups.flatMap Prod.snd

theorem count : layouts.length=2016 := by decide +kernel

private theorem oldNormals : ∀ k l,(7,k,l)∈CoreGeometry.possible → k=0 ∨ k=6 ∨ k=7 ∨ k=13 := by decide +kernel

theorem all_prices (prices : ∀ v∈layouts,v.failsJoint) : PriceAll 7 := by
  intro k l pair
  have sub (gs : List Group) (h : gs∈[Book7Normal0.groups,Book7Normal6.groups,Book7Normal7.groups,Book7Normal13.groups]) : ∀ v∈gs.flatMap Prod.snd,v.failsJoint := by
    intro v hv
    obtain ⟨g,hg,mem⟩ := List.mem_flatMap.mp hv
    exact prices v (List.mem_flatMap.mpr ⟨g,List.mem_flatten.mpr ⟨gs,h,hg⟩,mem⟩)
  rcases oldNormals k l pair with rfl|rfl|rfl|rfl
  · exact Book7Normal0.covers_all (sub _ (by simp)) l pair
  · exact Book7Normal6.covers_all (sub _ (by simp)) l pair
  · exact Book7Normal7.covers_all (sub _ (by simp)) l pair
  · exact Book7Normal13.covers_all (sub _ (by simp)) l pair

end Levine.Mixed.BasisFilter.Book7Routing
