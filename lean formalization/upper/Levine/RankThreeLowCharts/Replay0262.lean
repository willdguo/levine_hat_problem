import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal262 (_ : Nat) (s : List Nat) := index262.lookupStars (RankThreeLowData.stars 262) s

theorem tags262 : row262.agrees = true := by kernel_check_true

private theorem part262_0 : Segment (row262.fastSlot terminal262) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part262_4 : Segment (row262.fastSlot terminal262) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part262_8 : Segment (row262.fastSlot terminal262) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part262_12 : Segment (row262.fastSlot terminal262) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part262_16 : Segment (row262.fastSlot terminal262) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part262_20 : Segment (row262.fastSlot terminal262) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part262_24 : Segment (row262.fastSlot terminal262) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part262_28 : Segment (row262.fastSlot terminal262) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part262_32 : Segment (row262.fastSlot terminal262) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part262_36 : Segment (row262.fastSlot terminal262) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part262_40 : Segment (row262.fastSlot terminal262) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part262_44 : Segment (row262.fastSlot terminal262) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part262_48 : Segment (row262.fastSlot terminal262) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part262_52 : Segment (row262.fastSlot terminal262) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part262_56 : Segment (row262.fastSlot terminal262) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part262_60 : Segment (row262.fastSlot terminal262) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay262 : row262.run terminal262 = true :=
  row262.run_of_fast_segment (by decide) terminal262 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part262_0 part262_4) (combine part262_8 part262_12)) (combine (combine part262_16 part262_20) (combine part262_24 part262_28))) (combine (combine (combine part262_32 part262_36) (combine part262_40 part262_44)) (combine (combine part262_48 part262_52) (combine part262_56 part262_60))))

end Levine.RankThreeLowCharts
