import Levine.MixedCertificates.Book8Normal0
import Levine.MixedCertificates.Book8Normal6
import Levine.MixedCertificates.Book8Normal7
import Levine.MixedCertificates.Book8Normal13

namespace Levine.Mixed.BasisFilter.Book8Routing

def groups : List Group := [Book8Normal0.groups,Book8Normal6.groups,Book8Normal7.groups,Book8Normal13.groups].flatten

def layouts : List Layout := groups.flatMap Prod.snd

theorem count : layouts.length=2016 := by decide +kernel

private theorem oldNormals : ∀ k l,(8,k,l)∈CoreGeometry.possible → k=0 ∨ k=6 ∨ k=7 ∨ k=13 := by decide +kernel

theorem all_prices (prices : ∀ v∈layouts,v.failsJoint) : PriceAll 8 := by
  intro k l pair
  have sub (gs : List Group) (h : gs∈[Book8Normal0.groups,Book8Normal6.groups,Book8Normal7.groups,Book8Normal13.groups]) : ∀ v∈gs.flatMap Prod.snd,v.failsJoint := by
    intro v hv
    obtain ⟨g,hg,mem⟩ := List.mem_flatMap.mp hv
    exact prices v (List.mem_flatMap.mpr ⟨g,List.mem_flatten.mpr ⟨gs,h,hg⟩,mem⟩)
  rcases oldNormals k l pair with rfl|rfl|rfl|rfl
  · exact Book8Normal0.covers_all (sub _ (by simp)) l pair
  · exact Book8Normal6.covers_all (sub _ (by simp)) l pair
  · exact Book8Normal7.covers_all (sub _ (by simp)) l pair
  · exact Book8Normal13.covers_all (sub _ (by simp)) l pair

end Levine.Mixed.BasisFilter.Book8Routing
