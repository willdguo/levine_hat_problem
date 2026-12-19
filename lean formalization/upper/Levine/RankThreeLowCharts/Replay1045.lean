import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1045 (_ : Nat) (_ : List Nat) := false

theorem tags1045 : row1045.agrees = true := by kernel_check_true

private theorem part1045_0 : Segment (row1045.fastSlot terminal1045) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1045_4 : Segment (row1045.fastSlot terminal1045) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1045_8 : Segment (row1045.fastSlot terminal1045) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1045_12 : Segment (row1045.fastSlot terminal1045) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1045_16 : Segment (row1045.fastSlot terminal1045) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1045_20 : Segment (row1045.fastSlot terminal1045) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1045_24 : Segment (row1045.fastSlot terminal1045) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1045_28 : Segment (row1045.fastSlot terminal1045) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1045_32 : Segment (row1045.fastSlot terminal1045) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1045_36 : Segment (row1045.fastSlot terminal1045) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1045_40 : Segment (row1045.fastSlot terminal1045) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1045_44 : Segment (row1045.fastSlot terminal1045) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1045_48 : Segment (row1045.fastSlot terminal1045) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1045_52 : Segment (row1045.fastSlot terminal1045) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1045_56 : Segment (row1045.fastSlot terminal1045) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1045_60 : Segment (row1045.fastSlot terminal1045) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1045 : row1045.run terminal1045 = true :=
  row1045.run_of_fast_segment (by decide) terminal1045 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1045_0 part1045_4) (combine part1045_8 part1045_12)) (combine (combine part1045_16 part1045_20) (combine part1045_24 part1045_28))) (combine (combine (combine part1045_32 part1045_36) (combine part1045_40 part1045_44)) (combine (combine part1045_48 part1045_52) (combine part1045_56 part1045_60))))

end Levine.RankThreeLowCharts
