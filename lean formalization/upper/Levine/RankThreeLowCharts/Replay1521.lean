import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data54

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1521 (_ : Nat) (_ : List Nat) := false

theorem tags1521 : row1521.agrees = true := by kernel_check_true

private theorem part1521_0 : Segment (row1521.fastSlot terminal1521) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1521_4 : Segment (row1521.fastSlot terminal1521) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1521_8 : Segment (row1521.fastSlot terminal1521) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1521_12 : Segment (row1521.fastSlot terminal1521) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1521_16 : Segment (row1521.fastSlot terminal1521) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1521_20 : Segment (row1521.fastSlot terminal1521) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1521_24 : Segment (row1521.fastSlot terminal1521) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1521_28 : Segment (row1521.fastSlot terminal1521) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1521_32 : Segment (row1521.fastSlot terminal1521) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1521_36 : Segment (row1521.fastSlot terminal1521) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1521_40 : Segment (row1521.fastSlot terminal1521) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1521_44 : Segment (row1521.fastSlot terminal1521) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1521_48 : Segment (row1521.fastSlot terminal1521) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1521_52 : Segment (row1521.fastSlot terminal1521) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1521_56 : Segment (row1521.fastSlot terminal1521) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1521_60 : Segment (row1521.fastSlot terminal1521) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1521 : row1521.run terminal1521 = true :=
  row1521.run_of_fast_segment (by decide) terminal1521 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1521_0 part1521_4) (combine part1521_8 part1521_12)) (combine (combine part1521_16 part1521_20) (combine part1521_24 part1521_28))) (combine (combine (combine part1521_32 part1521_36) (combine part1521_40 part1521_44)) (combine (combine part1521_48 part1521_52) (combine part1521_56 part1521_60))))

end Levine.RankThreeLowCharts
