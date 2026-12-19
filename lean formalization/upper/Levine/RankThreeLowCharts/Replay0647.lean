import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal647 (_ : Nat) (s : List Nat) := index647.lookupStars (RankThreeLowData.stars 647) s

theorem tags647 : row647.agrees = true := by kernel_check_true

private theorem part647_0 : Segment (row647.fastSlot terminal647) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part647_4 : Segment (row647.fastSlot terminal647) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part647_8 : Segment (row647.fastSlot terminal647) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part647_12 : Segment (row647.fastSlot terminal647) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part647_16 : Segment (row647.fastSlot terminal647) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part647_20 : Segment (row647.fastSlot terminal647) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part647_24 : Segment (row647.fastSlot terminal647) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part647_28 : Segment (row647.fastSlot terminal647) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part647_32 : Segment (row647.fastSlot terminal647) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part647_36 : Segment (row647.fastSlot terminal647) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part647_40 : Segment (row647.fastSlot terminal647) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part647_44 : Segment (row647.fastSlot terminal647) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part647_48 : Segment (row647.fastSlot terminal647) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part647_52 : Segment (row647.fastSlot terminal647) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part647_56 : Segment (row647.fastSlot terminal647) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part647_60 : Segment (row647.fastSlot terminal647) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay647 : row647.run terminal647 = true :=
  row647.run_of_fast_segment (by decide) terminal647 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part647_0 part647_4) (combine part647_8 part647_12)) (combine (combine part647_16 part647_20) (combine part647_24 part647_28))) (combine (combine (combine part647_32 part647_36) (combine part647_40 part647_44)) (combine (combine part647_48 part647_52) (combine part647_56 part647_60))))

end Levine.RankThreeLowCharts
