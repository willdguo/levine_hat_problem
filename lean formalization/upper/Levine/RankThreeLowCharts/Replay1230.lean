import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1230 (_ : Nat) (_ : List Nat) := false

theorem tags1230 : row1230.agrees = true := by kernel_check_true

private theorem part1230_0 : Segment (row1230.fastSlot terminal1230) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1230_4 : Segment (row1230.fastSlot terminal1230) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1230_8 : Segment (row1230.fastSlot terminal1230) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1230_12 : Segment (row1230.fastSlot terminal1230) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1230_16 : Segment (row1230.fastSlot terminal1230) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1230_20 : Segment (row1230.fastSlot terminal1230) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1230_24 : Segment (row1230.fastSlot terminal1230) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1230_28 : Segment (row1230.fastSlot terminal1230) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1230_32 : Segment (row1230.fastSlot terminal1230) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1230_36 : Segment (row1230.fastSlot terminal1230) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1230_40 : Segment (row1230.fastSlot terminal1230) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1230_44 : Segment (row1230.fastSlot terminal1230) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1230_48 : Segment (row1230.fastSlot terminal1230) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1230_52 : Segment (row1230.fastSlot terminal1230) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1230_56 : Segment (row1230.fastSlot terminal1230) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1230_60 : Segment (row1230.fastSlot terminal1230) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1230 : row1230.run terminal1230 = true :=
  row1230.run_of_fast_segment (by decide) terminal1230 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1230_0 part1230_4) (combine part1230_8 part1230_12)) (combine (combine part1230_16 part1230_20) (combine part1230_24 part1230_28))) (combine (combine (combine part1230_32 part1230_36) (combine part1230_40 part1230_44)) (combine (combine part1230_48 part1230_52) (combine part1230_56 part1230_60))))

end Levine.RankThreeLowCharts
