import Levine.RankSevenRemainingCores
import Levine.SignedCoreFlags
import Levine.Quotient.CensusBoolean
import Levine.TetrahedronScreen

/-! The first nine slots of the chart carry all four parity equations.
A flag consists of the restriction of the cut and of the exterior to
those slots. Its two-unit discount applies to that pair alone. -/
namespace Levine.RankSeven.Fourth

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus SignedCorePrice
open WeightedCuts RemainingCores
open private ones all_weights from Levine.TetrahedronScreen
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

abbrev slot := RemainingCores.loc 2

def codes : List ℕ :=
  [0,337,402,195,484,181,118,295,504,169,106,315,28,333,398,223]

def prices : List Flags := [
  [(118,118), (118,223), (181,181), (181,223)],
  [(295,295), (295,315), (484,484), (484,504)],
  [(315,315), (378,504), (378,315), (441,504), (441,315), (504,504)],
  [(93,333), (93,223), (158,398), (158,223), (223,333), (223,398), (223,223),
    (333,333), (333,223), (398,398), (398,223), (463,333), (463,398), (463,223)],
  [(195,195), (195,223), (223,195), (223,223), (463,195), (463,223), (467,195), (467,223)]]

def price (j : Fin 7) : Flags := prices[j.val % 5]?.getD []

private theorem complete : ∀ t : Four, core slot (member t) ∈ codes := by decide +kernel

private theorem listed : ∀ fs ∈ prices, ∃ j : Fin 7, price j = fs := by
  intro fs h
  simp only [prices,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl
  · exact ⟨0,rfl⟩
  · exact ⟨1,rfl⟩
  · exact ⟨2,rfl⟩
  · exact ⟨3,rfl⟩
  · exact ⟨4,rfl⟩

def charge (j : Fin 7) (c : Point → Bool) (t : Four) : ℤ :=
  hits c t - if Penalty slot (price j) c t then 2 else 0

theorem one_price {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 7 4))
    (ok : (graphList 2).all (passes codes prices) = true) :
    ∃ u : Fin 7, ∀ (x : Word n) (a b : Four),
      hitsAt ones i j x a - hitsAt ones i j x b ≤ 8 * charge u (active i j x) (a+b) := by
  obtain ⟨hats,nd,mem,endpoints⟩ := physical_graphs i j distinct 2 image
  have pass := List.all_eq_true.mp ok _ mem
  obtain ⟨fs,hfs,safe⟩ := SignedCorePrice.covers slot distinct hats nd endpoints codes complete prices pass
  obtain ⟨u,rfl⟩ := listed _ hfs
  refine ⟨u, fun x a b => ?_⟩
  have h := local_bound (i:=i) (j:=j) ones 8 x a b (Penalty slot (price u) (active i j x) (a+b))
    (fun loss => by
      obtain ⟨v,hv,ht,ha⟩ := safe x a (a+b) loss
      exact ⟨v,hv,ht,ha,(all_weights v).ge⟩)
  simp only [raw,all_weights,← Finset.mul_sum] at h
  unfold charge hits
  split <;> split_ifs at h <;> first | contradiction | linarith

end Levine.RankSeven.Fourth
