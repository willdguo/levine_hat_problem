import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal303 (_ : Nat) (_ : List Nat) := false

theorem tags303 : row303.agrees = true := by kernel_check_true

private theorem part303_0 : Segment (row303.fastSlot terminal303) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part303_4 : Segment (row303.fastSlot terminal303) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part303_8 : Segment (row303.fastSlot terminal303) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part303_12 : Segment (row303.fastSlot terminal303) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part303_16 : Segment (row303.fastSlot terminal303) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part303_20 : Segment (row303.fastSlot terminal303) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part303_24 : Segment (row303.fastSlot terminal303) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part303_28 : Segment (row303.fastSlot terminal303) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part303_32 : Segment (row303.fastSlot terminal303) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part303_36 : Segment (row303.fastSlot terminal303) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part303_40 : Segment (row303.fastSlot terminal303) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part303_44 : Segment (row303.fastSlot terminal303) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part303_48 : Segment (row303.fastSlot terminal303) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part303_52 : Segment (row303.fastSlot terminal303) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part303_56 : Segment (row303.fastSlot terminal303) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part303_60 : Segment (row303.fastSlot terminal303) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay303 : row303.run terminal303 = true :=
  row303.run_of_fast_segment (by decide) terminal303 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part303_0 part303_4) (combine part303_8 part303_12)) (combine (combine part303_16 part303_20) (combine part303_24 part303_28))) (combine (combine (combine part303_32 part303_36) (combine part303_40 part303_44)) (combine (combine part303_48 part303_52) (combine part303_56 part303_60))))

end Levine.RankThreeLowCharts
