import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1196 (_ : Nat) (_ : List Nat) := false

theorem tags1196 : row1196.agrees = true := by kernel_check_true

private theorem part1196_0 : Segment (row1196.fastSlot terminal1196) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1196_4 : Segment (row1196.fastSlot terminal1196) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1196_8 : Segment (row1196.fastSlot terminal1196) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1196_12 : Segment (row1196.fastSlot terminal1196) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1196_16 : Segment (row1196.fastSlot terminal1196) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1196_20 : Segment (row1196.fastSlot terminal1196) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1196_24 : Segment (row1196.fastSlot terminal1196) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1196_28 : Segment (row1196.fastSlot terminal1196) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1196_32 : Segment (row1196.fastSlot terminal1196) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1196_36 : Segment (row1196.fastSlot terminal1196) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1196_40 : Segment (row1196.fastSlot terminal1196) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1196_44 : Segment (row1196.fastSlot terminal1196) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1196_48 : Segment (row1196.fastSlot terminal1196) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1196_52 : Segment (row1196.fastSlot terminal1196) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1196_56 : Segment (row1196.fastSlot terminal1196) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1196_60 : Segment (row1196.fastSlot terminal1196) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1196 : row1196.run terminal1196 = true :=
  row1196.run_of_fast_segment (by decide) terminal1196 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1196_0 part1196_4) (combine part1196_8 part1196_12)) (combine (combine part1196_16 part1196_20) (combine part1196_24 part1196_28))) (combine (combine (combine part1196_32 part1196_36) (combine part1196_40 part1196_44)) (combine (combine part1196_48 part1196_52) (combine part1196_56 part1196_60))))

end Levine.RankThreeLowCharts
