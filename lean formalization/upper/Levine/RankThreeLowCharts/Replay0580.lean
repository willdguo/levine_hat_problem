import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal580 (_ : Nat) (s : List Nat) := index580.lookupStars (RankThreeLowData.stars 580) s

theorem tags580 : row580.agrees = true := by kernel_check_true

private theorem part580_0 : Segment (row580.fastSlot terminal580) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part580_4 : Segment (row580.fastSlot terminal580) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part580_8 : Segment (row580.fastSlot terminal580) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part580_12 : Segment (row580.fastSlot terminal580) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part580_16 : Segment (row580.fastSlot terminal580) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part580_20 : Segment (row580.fastSlot terminal580) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part580_24 : Segment (row580.fastSlot terminal580) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part580_28 : Segment (row580.fastSlot terminal580) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part580_32 : Segment (row580.fastSlot terminal580) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part580_36 : Segment (row580.fastSlot terminal580) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part580_40 : Segment (row580.fastSlot terminal580) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part580_44 : Segment (row580.fastSlot terminal580) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part580_48 : Segment (row580.fastSlot terminal580) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part580_52 : Segment (row580.fastSlot terminal580) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part580_56 : Segment (row580.fastSlot terminal580) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part580_60 : Segment (row580.fastSlot terminal580) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay580 : row580.run terminal580 = true :=
  row580.run_of_fast_segment (by decide) terminal580 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part580_0 part580_4) (combine part580_8 part580_12)) (combine (combine part580_16 part580_20) (combine part580_24 part580_28))) (combine (combine (combine part580_32 part580_36) (combine part580_40 part580_44)) (combine (combine part580_48 part580_52) (combine part580_56 part580_60))))

end Levine.RankThreeLowCharts
