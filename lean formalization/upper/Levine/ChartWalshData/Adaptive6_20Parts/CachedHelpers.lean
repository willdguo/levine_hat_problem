import Levine.ChartWalshData.Adaptive6_20Parts.Helpers
import Levine.ChartWalshData.Adaptive6_20Parts.Cache0
import Levine.ChartWalshData.Adaptive6_20Parts.Cache1
import Levine.ChartWalshData.Adaptive6_20Parts.Cache2

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open scoped BigOperators

def cachedPays (p : FourSubspaces.Index) (path : List ℕ) : Bool :=
  decide (0 ≤ sumFloors (cachedFloor 6 get0 path) p) ||
  decide (0 ≤ sumFloors (cachedFloor 6 get1 path) p) ||
  decide (0 ≤ sumFloors (cachedFloor 6 get2 path) p)

private theorem pay_of_cache (c : Certificate) (get : ℕ → ℤ)
    (mem : c ∈ plan.prices) (ok : cacheOK 6 (profit c) get = true)
    (p : FourSubspaces.Index) (path : List ℕ) (len : path.length ≤ 6)
    (paid : decide (0 ≤ sumFloors (cachedFloor 6 get path) p) = true) :
    pays 6 plan p path = true := by
  have bound := of_decide_eq_true paid
  rw [sumFloors_eq] at bound
  have enough : 0 ≤ sumFloors (floorAt 6 (spectrum 6 (profit c)) path) p := by
    rw [sumFloors_eq]
    exact bound.trans (Finset.sum_le_sum (fun s _ => cached_le ok path len s))
  exact List.any_eq_true.mpr ⟨c, mem, decide_eq_true enough⟩

private theorem cachedPays_sound (p : FourSubspaces.Index) (path : List ℕ)
    (len : path.length ≤ 6) (h : cachedPays p path = true) :
    pays 6 plan p path = true := by
  unfold cachedPays at h
  rcases Bool.or_eq_true_iff.mp h with h | h
  · rcases Bool.or_eq_true_iff.mp h with h | h
    · exact pay_of_cache price0 get0 (by simp [plan]) cache0_ok p path len h
    · exact pay_of_cache price1 get1 (by simp [plan]) cache1_ok p path len h
  · exact pay_of_cache price2 get2 (by simp [plan]) cache2_ok p path len h

private theorem visit_cached (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ)
    (len : path.length + n ≤ 6)
    (h : visit p (cachedPays p) n path = true) :
    visit p (pays 6 plan p) n path = true := by
  induction n generalizing path with
  | zero => exact cachedPays_sound p path (by omega) h
  | succ n ih =>
    rw [visit] at h ⊢
    rcases Bool.or_eq_true_iff.mp h with paid | all
    · exact Bool.or_eq_true_iff.mpr (Or.inl (cachedPays_sound p path (by omega) paid))
    · apply Bool.or_eq_true_iff.mpr
      right
      apply List.all_eq_true.mpr
      intro a ha
      exact ih (a::path) (by simp; omega) (List.all_eq_true.mp all a ha)

def cachedCoverageBit (i : ℕ) : Bool :=
  if h : i < 67 then
    let p : FourSubspaces.Index := ⟨i,h⟩
    !allowed 6 plan.lower (FourSubspaces.basis p).length ||
      visit p (cachedPays p) 6 []
  else false

theorem complete_of_cached_parts (rows : Holds cachedCoverageBit 0 67) :
    complete 6 plan = true := by
  unfold complete
  apply List.all_eq_true.mpr
  intro p hp
  have h : (!allowed 6 plan.lower (FourSubspaces.basis p).length ||
      visit p (cachedPays p) 6 []) = true := by
    simpa only [cachedCoverageBit, dif_pos p.isLt] using rows p.val (Nat.zero_le _) p.isLt
  rcases Bool.or_eq_true_iff.mp h with skip | pass
  · exact Bool.or_eq_true_iff.mpr (Or.inl skip)
  · exact Bool.or_eq_true_iff.mpr (Or.inr (visit_cached p 6 [] (by decide) pass))

end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
