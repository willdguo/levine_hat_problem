import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1058 (_ : Nat) (_ : List Nat) := false

theorem tags1058 : row1058.agrees = true := by kernel_check_true

private theorem part1058_0 : Segment (row1058.fastSlot terminal1058) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1058_4 : Segment (row1058.fastSlot terminal1058) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1058_8 : Segment (row1058.fastSlot terminal1058) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1058_12 : Segment (row1058.fastSlot terminal1058) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1058_16 : Segment (row1058.fastSlot terminal1058) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1058_20 : Segment (row1058.fastSlot terminal1058) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1058_24 : Segment (row1058.fastSlot terminal1058) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1058_28 : Segment (row1058.fastSlot terminal1058) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1058_32 : Segment (row1058.fastSlot terminal1058) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1058_36 : Segment (row1058.fastSlot terminal1058) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1058_40 : Segment (row1058.fastSlot terminal1058) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1058_44 : Segment (row1058.fastSlot terminal1058) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1058_48 : Segment (row1058.fastSlot terminal1058) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1058_52 : Segment (row1058.fastSlot terminal1058) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1058_56 : Segment (row1058.fastSlot terminal1058) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1058_60 : Segment (row1058.fastSlot terminal1058) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1058 : row1058.run terminal1058 = true :=
  row1058.run_of_fast_segment (by decide) terminal1058 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1058_0 part1058_4) (combine part1058_8 part1058_12)) (combine (combine part1058_16 part1058_20) (combine part1058_24 part1058_28))) (combine (combine (combine part1058_32 part1058_36) (combine part1058_40 part1058_44)) (combine (combine part1058_48 part1058_52) (combine part1058_56 part1058_60))))

end Levine.RankThreeLowCharts
