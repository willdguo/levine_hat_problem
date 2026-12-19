import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal295 (_ : Nat) (_ : List Nat) := false

theorem tags295 : row295.agrees = true := by kernel_check_true

private theorem part295_0 : Segment (row295.fastSlot terminal295) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part295_4 : Segment (row295.fastSlot terminal295) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part295_8 : Segment (row295.fastSlot terminal295) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part295_12 : Segment (row295.fastSlot terminal295) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part295_16 : Segment (row295.fastSlot terminal295) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part295_20 : Segment (row295.fastSlot terminal295) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part295_24 : Segment (row295.fastSlot terminal295) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part295_28 : Segment (row295.fastSlot terminal295) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part295_32 : Segment (row295.fastSlot terminal295) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part295_36 : Segment (row295.fastSlot terminal295) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part295_40 : Segment (row295.fastSlot terminal295) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part295_44 : Segment (row295.fastSlot terminal295) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part295_48 : Segment (row295.fastSlot terminal295) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part295_52 : Segment (row295.fastSlot terminal295) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part295_56 : Segment (row295.fastSlot terminal295) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part295_60 : Segment (row295.fastSlot terminal295) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay295 : row295.run terminal295 = true :=
  row295.run_of_fast_segment (by decide) terminal295 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part295_0 part295_4) (combine part295_8 part295_12)) (combine (combine part295_16 part295_20) (combine part295_24 part295_28))) (combine (combine (combine part295_32 part295_36) (combine part295_40 part295_44)) (combine (combine part295_48 part295_52) (combine part295_56 part295_60))))

end Levine.RankThreeLowCharts
