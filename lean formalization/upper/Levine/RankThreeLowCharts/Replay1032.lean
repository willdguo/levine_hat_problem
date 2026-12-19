import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data45

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1032 (_ : Nat) (_ : List Nat) := false

theorem tags1032 : row1032.agrees = true := by kernel_check_true

private theorem part1032_0 : Segment (row1032.fastSlot terminal1032) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1032_4 : Segment (row1032.fastSlot terminal1032) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1032_8 : Segment (row1032.fastSlot terminal1032) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1032_12 : Segment (row1032.fastSlot terminal1032) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1032_16 : Segment (row1032.fastSlot terminal1032) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1032_20 : Segment (row1032.fastSlot terminal1032) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1032_24 : Segment (row1032.fastSlot terminal1032) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1032_28 : Segment (row1032.fastSlot terminal1032) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1032_32 : Segment (row1032.fastSlot terminal1032) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1032_36 : Segment (row1032.fastSlot terminal1032) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1032_40 : Segment (row1032.fastSlot terminal1032) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1032_44 : Segment (row1032.fastSlot terminal1032) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1032_48 : Segment (row1032.fastSlot terminal1032) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1032_52 : Segment (row1032.fastSlot terminal1032) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1032_56 : Segment (row1032.fastSlot terminal1032) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1032_60 : Segment (row1032.fastSlot terminal1032) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1032 : row1032.run terminal1032 = true :=
  row1032.run_of_fast_segment (by decide) terminal1032 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1032_0 part1032_4) (combine part1032_8 part1032_12)) (combine (combine part1032_16 part1032_20) (combine part1032_24 part1032_28))) (combine (combine (combine part1032_32 part1032_36) (combine part1032_40 part1032_44)) (combine (combine part1032_48 part1032_52) (combine part1032_56 part1032_60))))

end Levine.RankThreeLowCharts
