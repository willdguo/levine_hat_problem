import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data45

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1031 (_ : Nat) (_ : List Nat) := false

theorem tags1031 : row1031.agrees = true := by kernel_check_true

private theorem part1031_0 : Segment (row1031.fastSlot terminal1031) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1031_4 : Segment (row1031.fastSlot terminal1031) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1031_8 : Segment (row1031.fastSlot terminal1031) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1031_12 : Segment (row1031.fastSlot terminal1031) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1031_16 : Segment (row1031.fastSlot terminal1031) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1031_20 : Segment (row1031.fastSlot terminal1031) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1031_24 : Segment (row1031.fastSlot terminal1031) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1031_28 : Segment (row1031.fastSlot terminal1031) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1031_32 : Segment (row1031.fastSlot terminal1031) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1031_36 : Segment (row1031.fastSlot terminal1031) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1031_40 : Segment (row1031.fastSlot terminal1031) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1031_44 : Segment (row1031.fastSlot terminal1031) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1031_48 : Segment (row1031.fastSlot terminal1031) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1031_52 : Segment (row1031.fastSlot terminal1031) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1031_56 : Segment (row1031.fastSlot terminal1031) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1031_60 : Segment (row1031.fastSlot terminal1031) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1031 : row1031.run terminal1031 = true :=
  row1031.run_of_fast_segment (by decide) terminal1031 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1031_0 part1031_4) (combine part1031_8 part1031_12)) (combine (combine part1031_16 part1031_20) (combine part1031_24 part1031_28))) (combine (combine (combine part1031_32 part1031_36) (combine part1031_40 part1031_44)) (combine (combine part1031_48 part1031_52) (combine part1031_56 part1031_60))))

end Levine.RankThreeLowCharts
