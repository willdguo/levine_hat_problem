import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal270 (_ : Nat) (_ : List Nat) := false

theorem tags270 : row270.agrees = true := by kernel_check_true

private theorem part270_0 : Segment (row270.fastSlot terminal270) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part270_4 : Segment (row270.fastSlot terminal270) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part270_8 : Segment (row270.fastSlot terminal270) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part270_12 : Segment (row270.fastSlot terminal270) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part270_16 : Segment (row270.fastSlot terminal270) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part270_20 : Segment (row270.fastSlot terminal270) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part270_24 : Segment (row270.fastSlot terminal270) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part270_28 : Segment (row270.fastSlot terminal270) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part270_32 : Segment (row270.fastSlot terminal270) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part270_36 : Segment (row270.fastSlot terminal270) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part270_40 : Segment (row270.fastSlot terminal270) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part270_44 : Segment (row270.fastSlot terminal270) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part270_48 : Segment (row270.fastSlot terminal270) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part270_52 : Segment (row270.fastSlot terminal270) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part270_56 : Segment (row270.fastSlot terminal270) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part270_60 : Segment (row270.fastSlot terminal270) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay270 : row270.run terminal270 = true :=
  row270.run_of_fast_segment (by decide) terminal270 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part270_0 part270_4) (combine part270_8 part270_12)) (combine (combine part270_16 part270_20) (combine part270_24 part270_28))) (combine (combine (combine part270_32 part270_36) (combine part270_40 part270_44)) (combine (combine part270_48 part270_52) (combine part270_56 part270_60))))

end Levine.RankThreeLowCharts
