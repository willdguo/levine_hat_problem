import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal605 (_ : Nat) (_ : List Nat) := false

theorem tags605 : row605.agrees = true := by kernel_check_true

private theorem part605_0 : Segment (row605.fastSlot terminal605) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part605_4 : Segment (row605.fastSlot terminal605) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part605_8 : Segment (row605.fastSlot terminal605) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part605_12 : Segment (row605.fastSlot terminal605) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part605_16 : Segment (row605.fastSlot terminal605) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part605_20 : Segment (row605.fastSlot terminal605) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part605_24 : Segment (row605.fastSlot terminal605) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part605_28 : Segment (row605.fastSlot terminal605) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part605_32 : Segment (row605.fastSlot terminal605) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part605_36 : Segment (row605.fastSlot terminal605) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part605_40 : Segment (row605.fastSlot terminal605) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part605_44 : Segment (row605.fastSlot terminal605) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part605_48 : Segment (row605.fastSlot terminal605) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part605_52 : Segment (row605.fastSlot terminal605) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part605_56 : Segment (row605.fastSlot terminal605) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part605_60 : Segment (row605.fastSlot terminal605) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay605 : row605.run terminal605 = true :=
  row605.run_of_fast_segment (by decide) terminal605 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part605_0 part605_4) (combine part605_8 part605_12)) (combine (combine part605_16 part605_20) (combine part605_24 part605_28))) (combine (combine (combine part605_32 part605_36) (combine part605_40 part605_44)) (combine (combine part605_48 part605_52) (combine part605_56 part605_60))))

end Levine.RankThreeLowCharts
