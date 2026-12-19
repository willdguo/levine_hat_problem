import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal646 (_ : Nat) (_ : List Nat) := false

theorem tags646 : row646.agrees = true := by kernel_check_true

private theorem part646_0 : Segment (row646.fastSlot terminal646) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part646_4 : Segment (row646.fastSlot terminal646) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part646_8 : Segment (row646.fastSlot terminal646) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part646_12 : Segment (row646.fastSlot terminal646) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part646_16 : Segment (row646.fastSlot terminal646) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part646_20 : Segment (row646.fastSlot terminal646) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part646_24 : Segment (row646.fastSlot terminal646) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part646_28 : Segment (row646.fastSlot terminal646) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part646_32 : Segment (row646.fastSlot terminal646) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part646_36 : Segment (row646.fastSlot terminal646) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part646_40 : Segment (row646.fastSlot terminal646) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part646_44 : Segment (row646.fastSlot terminal646) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part646_48 : Segment (row646.fastSlot terminal646) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part646_52 : Segment (row646.fastSlot terminal646) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part646_56 : Segment (row646.fastSlot terminal646) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part646_60 : Segment (row646.fastSlot terminal646) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay646 : row646.run terminal646 = true :=
  row646.run_of_fast_segment (by decide) terminal646 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part646_0 part646_4) (combine part646_8 part646_12)) (combine (combine part646_16 part646_20) (combine part646_24 part646_28))) (combine (combine (combine part646_32 part646_36) (combine part646_40 part646_44)) (combine (combine part646_48 part646_52) (combine part646_56 part646_60))))

end Levine.RankThreeLowCharts
