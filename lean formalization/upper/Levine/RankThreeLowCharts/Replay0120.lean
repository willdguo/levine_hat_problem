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

def terminal120 (_ : Nat) (s : List Nat) := index120.lookupStars (RankThreeLowData.stars 120) s

theorem tags120 : row120.agrees = true := by kernel_check_true

private theorem part120_0 : Segment (row120.fastSlot terminal120) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part120_4 : Segment (row120.fastSlot terminal120) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part120_8 : Segment (row120.fastSlot terminal120) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part120_12 : Segment (row120.fastSlot terminal120) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part120_16 : Segment (row120.fastSlot terminal120) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part120_20 : Segment (row120.fastSlot terminal120) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part120_24 : Segment (row120.fastSlot terminal120) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part120_28 : Segment (row120.fastSlot terminal120) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part120_32 : Segment (row120.fastSlot terminal120) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part120_36 : Segment (row120.fastSlot terminal120) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part120_40 : Segment (row120.fastSlot terminal120) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part120_44 : Segment (row120.fastSlot terminal120) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part120_48 : Segment (row120.fastSlot terminal120) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part120_52 : Segment (row120.fastSlot terminal120) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part120_56 : Segment (row120.fastSlot terminal120) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part120_60 : Segment (row120.fastSlot terminal120) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay120 : row120.run terminal120 = true :=
  row120.run_of_fast_segment (by decide) terminal120 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part120_0 part120_4) (combine part120_8 part120_12)) (combine (combine part120_16 part120_20) (combine part120_24 part120_28))) (combine (combine (combine part120_32 part120_36) (combine part120_40 part120_44)) (combine (combine part120_48 part120_52) (combine part120_56 part120_60))))

end Levine.RankThreeLowCharts
