import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data47

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1115 (_ : Nat) (_ : List Nat) := false

theorem tags1115 : row1115.agrees = true := by kernel_check_true

private theorem part1115_0 : Segment (row1115.fastSlot terminal1115) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1115_4 : Segment (row1115.fastSlot terminal1115) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1115_8 : Segment (row1115.fastSlot terminal1115) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1115_12 : Segment (row1115.fastSlot terminal1115) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1115_16 : Segment (row1115.fastSlot terminal1115) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1115_20 : Segment (row1115.fastSlot terminal1115) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1115_24 : Segment (row1115.fastSlot terminal1115) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1115_28 : Segment (row1115.fastSlot terminal1115) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1115_32 : Segment (row1115.fastSlot terminal1115) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1115_36 : Segment (row1115.fastSlot terminal1115) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1115_40 : Segment (row1115.fastSlot terminal1115) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1115_44 : Segment (row1115.fastSlot terminal1115) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1115_48 : Segment (row1115.fastSlot terminal1115) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1115_52 : Segment (row1115.fastSlot terminal1115) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1115_56 : Segment (row1115.fastSlot terminal1115) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1115_60 : Segment (row1115.fastSlot terminal1115) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1115 : row1115.run terminal1115 = true :=
  row1115.run_of_fast_segment (by decide) terminal1115 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1115_0 part1115_4) (combine part1115_8 part1115_12)) (combine (combine part1115_16 part1115_20) (combine part1115_24 part1115_28))) (combine (combine (combine part1115_32 part1115_36) (combine part1115_40 part1115_44)) (combine (combine part1115_48 part1115_52) (combine part1115_56 part1115_60))))

end Levine.RankThreeLowCharts
