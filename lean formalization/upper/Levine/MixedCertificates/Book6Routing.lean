import Levine.MixedCertificates.Book6Normal0
import Levine.MixedCertificates.Book6Normal6
import Levine.MixedCertificates.Book6Normal7
import Levine.MixedCertificates.Book6Normal13

namespace Levine.Mixed.BasisFilter.Book6Routing

def groups : List Group := [Book6Normal0.groups,Book6Normal6.groups,Book6Normal7.groups,Book6Normal13.groups].flatten

def layouts : List Layout := groups.flatMap Prod.snd

theorem count : layouts.length=1248 := by decide +kernel

private theorem oldNormals : ∀ k l,(6,k,l)∈CoreGeometry.possible → k=0 ∨ k=6 ∨ k=7 ∨ k=13 := by decide +kernel

theorem all_prices (prices : ∀ v∈layouts,v.failsJoint) : PriceAll 6 := by
  intro k l pair
  have sub (gs : List Group) (h : gs∈[Book6Normal0.groups,Book6Normal6.groups,Book6Normal7.groups,Book6Normal13.groups]) : ∀ v∈gs.flatMap Prod.snd,v.failsJoint := by
    intro v hv
    obtain ⟨g,hg,mem⟩ := List.mem_flatMap.mp hv
    exact prices v (List.mem_flatMap.mpr ⟨g,List.mem_flatten.mpr ⟨gs,h,hg⟩,mem⟩)
  rcases oldNormals k l pair with rfl|rfl|rfl|rfl
  · exact Book6Normal0.covers_all (sub _ (by simp)) l pair
  · exact Book6Normal6.covers_all (sub _ (by simp)) l pair
  · exact Book6Normal7.covers_all (sub _ (by simp)) l pair
  · exact Book6Normal13.covers_all (sub _ (by simp)) l pair

end Levine.Mixed.BasisFilter.Book6Routing
