import Levine.RankFourLocalPrice
import Levine.RankFourLocalData.Rows0
import Levine.RankFourLocalData.Rows1
import Levine.RankFourLocalData.Rows2
import Levine.RankFourLocalData.Rows3
import Levine.RankFourLocalData.Rows4
import Levine.RankFourLocalData.Rows5
import Levine.RankFourLocalData.Rows6
import Levine.RankFourLocalData.Rows7
import Levine.RankFourLocalData.Rows8
import Levine.RankFourLocalData.Rows9
import Levine.RankFourLocalData.Rows10
import Levine.RankFourLocalData.Rows11

namespace Levine.RankFourLocal
open PhysicalChartRanks SpaceCensus

def receipts : List (ℕ × Certificate) :=
  rows0 ++ rows1 ++ rows2 ++ rows3 ++ rows4 ++ rows5 ++ rows6 ++ rows7 ++ rows8 ++ rows9 ++ rows10 ++ rows11

def selected (k : ℕ) := receipts.any (fun w => w.1 == k)

private theorem allChecked : receipts.all (fun w => test w.1 w.2) = true := by
  simp only [receipts, List.all_append, rows0_checked, rows1_checked, rows2_checked, rows3_checked, rows4_checked, rows5_checked, rows6_checked, rows7_checked, rows8_checked, rows9_checked, rows10_checked, rows11_checked, Bool.and_true]

theorem checked_of_selected (k : Fin (Archive.count 4)) (h : selected k.val=true) :
    Checked (Archive.basis 4 k.val) := by
  obtain ⟨w, mem, eq⟩ := List.any_eq_true.mp h
  have index : w.1 = k.val := beq_iff_eq.mp eq
  have pass := List.all_eq_true.mp allChecked w mem
  rw [index] at pass
  intro n
  exact @checked k.val (Archive.dims4 k.val (Nat.zero_le _) k.isLt) w.2 pass n

end Levine.RankFourLocal
