import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal892 (_ : Nat) (s : List Nat) := index892.lookupStars (RankThreeLowData.stars 892) s

theorem tags892 : row892.agrees = true := by kernel_check_true

private theorem part892_0 : Segment (row892.fastSlot terminal892) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part892_4 : Segment (row892.fastSlot terminal892) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part892_8 : Segment (row892.fastSlot terminal892) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part892_12 : Segment (row892.fastSlot terminal892) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part892_16 : Segment (row892.fastSlot terminal892) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part892_20 : Segment (row892.fastSlot terminal892) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part892_24 : Segment (row892.fastSlot terminal892) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part892_28 : Segment (row892.fastSlot terminal892) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part892_32 : Segment (row892.fastSlot terminal892) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part892_36 : Segment (row892.fastSlot terminal892) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part892_40 : Segment (row892.fastSlot terminal892) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part892_44 : Segment (row892.fastSlot terminal892) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part892_48 : Segment (row892.fastSlot terminal892) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part892_52 : Segment (row892.fastSlot terminal892) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part892_56 : Segment (row892.fastSlot terminal892) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part892_60 : Segment (row892.fastSlot terminal892) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay892 : row892.run terminal892 = true :=
  row892.run_of_fast_segment (by decide) terminal892 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part892_0 part892_4) (combine part892_8 part892_12)) (combine (combine part892_16 part892_20) (combine part892_24 part892_28))) (combine (combine (combine part892_32 part892_36) (combine part892_40 part892_44)) (combine (combine part892_48 part892_52) (combine part892_56 part892_60))))

end Levine.RankThreeLowCharts
