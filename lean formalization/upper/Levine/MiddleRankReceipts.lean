import Levine.MiddleRankCosts
import Levine.MiddleRankData.Rows4_0
import Levine.MiddleRankData.Rows4_1
import Levine.MiddleRankData.Rows4_2
import Levine.MiddleRankData.Rows4_3
import Levine.MiddleRankData.Rows4_4
import Levine.MiddleRankData.Rows4_5
import Levine.MiddleRankData.Rows4_6
import Levine.MiddleRankData.Rows5_0
import Levine.MiddleRankData.Rows6_0

/-! Every certificate concerns a single archived quotient. The checked list can
be used to remove its indices from the general physical-graph hypothesis. -/
namespace Levine.MiddleRankCosts

open SpaceCensus PhysicalChartRanks

def receipts (r : ℕ) : List (ℕ × Receipt) :=
  if r = 4 then rows4_0 ++ rows4_1 ++ rows4_2 ++ rows4_3 ++ rows4_4 ++ rows4_5 ++ rows4_6 else
  if r = 5 then rows5_0 else
  if r = 6 then rows6_0 else
  []

def selected (r k : ℕ) := (receipts r).any (fun w => w.1 == k)

private theorem allChecked (r : ℕ) : (receipts r).all (fun w => test r w.1 w.2) = true := by
  by_cases h4 : r = 4
  · subst r
    simp [receipts, List.all_append, rows4_0_checked, rows4_1_checked, rows4_2_checked, rows4_3_checked, rows4_4_checked, rows4_5_checked, rows4_6_checked]
  by_cases h5 : r = 5
  · subst r
    simp [receipts, List.all_append, rows5_0_checked]
  by_cases h6 : r = 6
  · subst r
    simp [receipts, List.all_append, rows6_0_checked]
  simp [receipts, h4, h5, h6]

theorem checked_of_selected {r : ℕ} (k : Fin (Archive.count r)) (good : selected r k.val = true) :
    Checked (Archive.basis r k.val) := by
  obtain ⟨w, mem, eq⟩ := List.any_eq_true.mp good
  have index : w.1 = k.val := beq_iff_eq.mp eq
  have pass := List.all_eq_true.mp (allChecked r) w mem
  rw [index] at pass
  apply checked _ w.2 pass
  by_cases h4 : r = 4
  · subst r
    exact Archive.dims4 k.val (Nat.zero_le _) k.isLt
  by_cases h5 : r = 5
  · subst r
    exact Archive.dims5 k.val (Nat.zero_le _) k.isLt
  by_cases h6 : r = 6
  · subst r
    exact Archive.dims6 k.val (Nat.zero_le _) k.isLt
  simp [receipts, h4, h5, h6] at mem

end Levine.MiddleRankCosts
