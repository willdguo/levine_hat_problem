import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data47

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1065 (_ : Nat) (_ : List Nat) := false

theorem tags1065 : row1065.agrees = true := by kernel_check_true

private theorem part1065_0 : Segment (row1065.fastSlot terminal1065) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1065_4 : Segment (row1065.fastSlot terminal1065) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1065_8 : Segment (row1065.fastSlot terminal1065) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1065_12 : Segment (row1065.fastSlot terminal1065) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1065_16 : Segment (row1065.fastSlot terminal1065) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1065_20 : Segment (row1065.fastSlot terminal1065) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1065_24 : Segment (row1065.fastSlot terminal1065) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1065_28 : Segment (row1065.fastSlot terminal1065) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1065_32 : Segment (row1065.fastSlot terminal1065) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1065_36 : Segment (row1065.fastSlot terminal1065) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1065_40 : Segment (row1065.fastSlot terminal1065) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1065_44 : Segment (row1065.fastSlot terminal1065) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1065_48 : Segment (row1065.fastSlot terminal1065) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1065_52 : Segment (row1065.fastSlot terminal1065) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1065_56 : Segment (row1065.fastSlot terminal1065) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1065_60 : Segment (row1065.fastSlot terminal1065) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1065 : row1065.run terminal1065 = true :=
  row1065.run_of_fast_segment (by decide) terminal1065 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1065_0 part1065_4) (combine part1065_8 part1065_12)) (combine (combine part1065_16 part1065_20) (combine part1065_24 part1065_28))) (combine (combine (combine part1065_32 part1065_36) (combine part1065_40 part1065_44)) (combine (combine part1065_48 part1065_52) (combine part1065_56 part1065_60))))

end Levine.RankThreeLowCharts
