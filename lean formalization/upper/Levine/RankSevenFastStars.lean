import Levine.RankSevenCoreStars
import Levine.GraphRankOneTables

/-! The direct insertion sort used in the rank-one census supplies
an executable version of the marked-star completeness check. -/

namespace Levine.RankSeven.Cores

open Anchor CutSpace GraphReduction QuotientBridge FiniteGame SpaceCensus Finset
open private sortedMasks perm_sorted from Levine.GraphRankOneTables
open scoped BigOperators

def fastSorted (l : List ℕ) := sortedMasks l

def fastCheck (family : List ℕ) (graphList : List (List ℕ)) :=
  StarSearch.check family (fun l=>graphList.contains (fastSorted l)) 30 0 0 []

theorem fastComplete (family : List ℕ) (graphList : List (List ℕ))
    (ok : fastCheck family graphList=true) (xs : List ℕ) (len : xs.length≤30)
    (tags : ∀ m∈xs,m∈family) (small : ∀ m∈xs,m<2^15)
    (nonzero : ∀ m∈xs,∃ v<15,m.testBit v=true) (counts : ∀ v<15,StarSearch.count xs v=2) :
    ∃ ys∈graphList,ys.Perm xs := by
  obtain ⟨ys,mem,eq⟩ := StarSearch.sound family (fun l=>graphList.contains (fastSorted l)) 30 0 0 [] xs
    len tags small nonzero (fun v hv=>by simpa [StarSearch.used,StarSearch.bit] using counts v hv) ok
  exact ⟨fastSorted ys,List.contains_iff_mem.mp mem,(perm_sorted _).trans (by simpa using eq)⟩

theorem fastPhysical {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (loc : Fin 15→Point) (family : List ℕ) (graphList : List (List ℕ))
    (bounded : ∀ z∈family,z<2^15) (ok : fastCheck family graphList=true)
    (allowed : ∀ c∈LinearMap.range (cutMap i j),tagAt loc c∈family) :
    ∃ hats : List (Fin n), hats.Nodup ∧
      (hats.map (fun k=>tagAt loc (cutMap i j (vertex k))))∈graphList ∧
      ∀ s, i (loc s)∈hats ∧ j (loc s)∈hats := by
  let L (v : Point) := loc (numbered.symm v)
  let tag (k : Fin n) := tagAt loc (cutMap i j (vertex k))
  have bit (k : Fin n) (s : Fin 15) : (tag k).testBit s.val=
      (decide (k=(i ∘ L) (numbered s)) != decide (k=(j ∘ L) (numbered s))) := by
    simpa only [L,Function.comp_apply,Equiv.symm_apply_apply,tag] using at_vertex i j loc k s
  obtain ⟨hats,nd,member,all⟩ := StarSearch.order_physical (i ∘ L) (j ∘ L) (fun v=>distinct _)
    tag bit family graphList (fun k _=>allowed _ (LinearMap.mem_range_self _ (vertex k)))
    bounded (fastComplete family graphList ok)
  exact ⟨hats,nd,member,fun s=>by simpa [L] using all (numbered s)⟩

end Levine.RankSeven.Cores
