import Levine.MixedCertificates.Book9Normal0
import Levine.MixedCertificates.Book9Normal6
import Levine.MixedCertificates.Book9Normal7
import Levine.MixedCertificates.Book9Normal13

namespace Levine.Mixed.BasisFilter.Book9Routing

def groups : List Group := [Book9Normal0.groups,Book9Normal6.groups,Book9Normal7.groups,Book9Normal13.groups].flatten

def layouts : List Layout := groups.flatMap Prod.snd

theorem count : layouts.length=2976 := by decide +kernel

private theorem oldNormals : ∀ k l,(9,k,l)∈CoreGeometry.possible → k=0 ∨ k=6 ∨ k=7 ∨ k=13 := by decide +kernel

theorem all_prices (prices : ∀ v∈layouts,v.failsJoint) : PriceAll 9 := by
  intro k l pair
  have sub (gs : List Group) (h : gs∈[Book9Normal0.groups,Book9Normal6.groups,Book9Normal7.groups,Book9Normal13.groups]) : ∀ v∈gs.flatMap Prod.snd,v.failsJoint := by
    intro v hv
    obtain ⟨g,hg,mem⟩ := List.mem_flatMap.mp hv
    exact prices v (List.mem_flatMap.mpr ⟨g,List.mem_flatten.mpr ⟨gs,h,hg⟩,mem⟩)
  rcases oldNormals k l pair with rfl|rfl|rfl|rfl
  · exact Book9Normal0.covers_all (sub _ (by simp)) l pair
  · exact Book9Normal6.covers_all (sub _ (by simp)) l pair
  · exact Book9Normal7.covers_all (sub _ (by simp)) l pair
  · exact Book9Normal13.covers_all (sub _ (by simp)) l pair

end Levine.Mixed.BasisFilter.Book9Routing
