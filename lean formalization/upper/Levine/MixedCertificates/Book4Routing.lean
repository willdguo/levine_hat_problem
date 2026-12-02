import Levine.MixedCertificates.Book4Normal0
import Levine.MixedCertificates.Book4Normal6
import Levine.MixedCertificates.Book4Normal7
import Levine.MixedCertificates.Book4Normal13

namespace Levine.Mixed.BasisFilter.Book4Routing

def groups : List Group := [Book4Normal0.groups,Book4Normal6.groups,Book4Normal7.groups,Book4Normal13.groups].flatten

def layouts : List Layout := groups.flatMap Prod.snd

theorem count : layouts.length=1872 := by decide +kernel

private theorem oldNormals : ∀ k l,(4,k,l)∈CoreGeometry.possible → k=0 ∨ k=6 ∨ k=7 ∨ k=13 := by decide +kernel

theorem all_prices (prices : ∀ v∈layouts,v.failsJoint) : PriceAll 4 := by
  intro k l pair
  have sub (gs : List Group) (h : gs∈[Book4Normal0.groups,Book4Normal6.groups,Book4Normal7.groups,Book4Normal13.groups]) : ∀ v∈gs.flatMap Prod.snd,v.failsJoint := by
    intro v hv
    obtain ⟨g,hg,mem⟩ := List.mem_flatMap.mp hv
    exact prices v (List.mem_flatMap.mpr ⟨g,List.mem_flatten.mpr ⟨gs,h,hg⟩,mem⟩)
  rcases oldNormals k l pair with rfl|rfl|rfl|rfl
  · exact Book4Normal0.covers_all (sub _ (by simp)) l pair
  · exact Book4Normal6.covers_all (sub _ (by simp)) l pair
  · exact Book4Normal7.covers_all (sub _ (by simp)) l pair
  · exact Book4Normal13.covers_all (sub _ (by simp)) l pair

end Levine.Mixed.BasisFilter.Book4Routing
