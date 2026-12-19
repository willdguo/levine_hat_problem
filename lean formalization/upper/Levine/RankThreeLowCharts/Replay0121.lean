import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal121 (_ : Nat) (s : List Nat) := index121.lookupStars (RankThreeLowData.stars 121) s

theorem tags121 : row121.agrees = true := by kernel_check_true

private theorem part121_0 : Segment (row121.fastSlot terminal121) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part121_4 : Segment (row121.fastSlot terminal121) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part121_8 : Segment (row121.fastSlot terminal121) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part121_12 : Segment (row121.fastSlot terminal121) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part121_16 : Segment (row121.fastSlot terminal121) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part121_20 : Segment (row121.fastSlot terminal121) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part121_24 : Segment (row121.fastSlot terminal121) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part121_28 : Segment (row121.fastSlot terminal121) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part121_32 : Segment (row121.fastSlot terminal121) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part121_36 : Segment (row121.fastSlot terminal121) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part121_40 : Segment (row121.fastSlot terminal121) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part121_44 : Segment (row121.fastSlot terminal121) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part121_48 : Segment (row121.fastSlot terminal121) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part121_52 : Segment (row121.fastSlot terminal121) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part121_56 : Segment (row121.fastSlot terminal121) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part121_60 : Segment (row121.fastSlot terminal121) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay121 : row121.run terminal121 = true :=
  row121.run_of_fast_segment (by decide) terminal121 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part121_0 part121_4) (combine part121_8 part121_12)) (combine (combine part121_16 part121_20) (combine part121_24 part121_28))) (combine (combine (combine part121_32 part121_36) (combine part121_40 part121_44)) (combine (combine part121_48 part121_52) (combine part121_56 part121_60))))

end Levine.RankThreeLowCharts
