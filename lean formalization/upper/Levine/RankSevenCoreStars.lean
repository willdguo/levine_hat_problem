import Levine.CensusStars
import Levine.RankSevenAmbient

/-! Restrict a physical graph to any marked list of edges, allowing
repetitions. A double-cover search on the restricted vertex stars then
gives an actual list of distinct physical hat names. Sorting star masks
makes the same certificate apply to every order in which they were found. -/

namespace Levine.RankSeven.Cores

open Anchor CutSpace GraphReduction QuotientBridge FiniteGame SpaceCensus Finset
open scoped BigOperators

def tagAt (loc : Fin 15→Point) (c : Point→Bit) := Quotient.encode (fun s=>c (loc s))

def sorted (l : List ℕ) := l.mergeSort (fun a b=>a≤b)

def starCheck (family : List ℕ) (graphList : List (List ℕ)) :=
  StarSearch.check family (fun l=>decide (sorted l∈graphList)) 30 0 0 []

theorem stars_complete (family : List ℕ) (graphList : List (List ℕ))
    (ok : starCheck family graphList=true) (xs : List ℕ) (len : xs.length≤30)
    (tags : ∀ m∈xs,m∈family) (small : ∀ m∈xs,m<2^15)
    (nonzero : ∀ m∈xs,∃ v<15,m.testBit v=true) (counts : ∀ v<15,StarSearch.count xs v=2) :
    ∃ ys∈graphList,ys.Perm xs := by
  obtain ⟨ys,mem,eq⟩ := StarSearch.sound family (fun l=>decide (sorted l∈graphList)) 30 0 0 [] xs
    len tags small nonzero (fun v hv=>by simpa [StarSearch.used,StarSearch.bit] using counts v hv) ok
  exact ⟨sorted ys,of_decide_eq_true mem,(List.mergeSort_perm _ _).trans (by simpa using eq)⟩

theorem at_vertex {n : ℕ} (i j : Point→Fin n) (loc : Fin 15→Point) (k : Fin n) (s : Fin 15) :
    (tagAt loc (cutMap i j (vertex k))).testBit s.val=
      (decide (k=i (loc s)) != decide (k=j (loc s))) := by
  rw [tagAt,encode_testBit,star_value]
  have eq : ∀ x y : Bool, decide (((if x then 1 else 0 : Bit)+(if y then 1 else 0))≠0)=(x != y) := by decide
  simpa only [decide_eq_true_eq] using eq (decide (k=i (loc s))) (decide (k=j (loc s)))

theorem physical_stars {n : ℕ} (i j : Point→Fin n) (distinct : ∀ v,i v≠j v)
    (loc : Fin 15→Point) (family : List ℕ) (graphList : List (List ℕ))
    (bounded : ∀ z∈family,z<2^15) (ok : starCheck family graphList=true)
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
    bounded (stars_complete family graphList ok)
  exact ⟨hats,nd,member,fun s=>by simpa [L] using all (numbered s)⟩

theorem ambient_stars {n : ℕ} (i j : Point→Fin n) (k : Fin 37)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 k.val))
    (loc : Fin 15→Point) (family : List ℕ)
    (allowed : ∀ x : Quotient.Q,tagAt loc (Ambient.packed 7 k.val x)∈family) :
    ∀ c∈LinearMap.range (cutMap i j),tagAt loc c∈family := by
  rintro _ ⟨y,rfl⟩
  have h : coordinates (cutMap i j y)∈decode (Archive.basis 7 k.val) :=
    image ▸ LinearMap.mem_range_self _ y
  obtain ⟨x,hx⟩ := (Ambient.packed_range _).mpr h
  rw [←hx];exact allowed _

end Levine.RankSeven.Cores
