import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data45

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1038 (_ : Nat) (_ : List Nat) := false

theorem tags1038 : row1038.agrees = true := by kernel_check_true

private theorem part1038_0 : Segment (row1038.fastSlot terminal1038) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1038_4 : Segment (row1038.fastSlot terminal1038) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1038_8 : Segment (row1038.fastSlot terminal1038) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1038_12 : Segment (row1038.fastSlot terminal1038) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1038_16 : Segment (row1038.fastSlot terminal1038) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1038_20 : Segment (row1038.fastSlot terminal1038) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1038_24 : Segment (row1038.fastSlot terminal1038) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1038_28 : Segment (row1038.fastSlot terminal1038) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1038_32 : Segment (row1038.fastSlot terminal1038) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1038_36 : Segment (row1038.fastSlot terminal1038) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1038_40 : Segment (row1038.fastSlot terminal1038) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1038_44 : Segment (row1038.fastSlot terminal1038) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1038_48 : Segment (row1038.fastSlot terminal1038) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1038_52 : Segment (row1038.fastSlot terminal1038) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1038_56 : Segment (row1038.fastSlot terminal1038) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1038_60 : Segment (row1038.fastSlot terminal1038) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1038 : row1038.run terminal1038 = true :=
  row1038.run_of_fast_segment (by decide) terminal1038 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1038_0 part1038_4) (combine part1038_8 part1038_12)) (combine (combine part1038_16 part1038_20) (combine part1038_24 part1038_28))) (combine (combine (combine part1038_32 part1038_36) (combine part1038_40 part1038_44)) (combine (combine part1038_48 part1038_52) (combine part1038_56 part1038_60))))

end Levine.RankThreeLowCharts
