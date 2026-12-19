import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data51

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1269 (_ : Nat) (_ : List Nat) := false

theorem tags1269 : row1269.agrees = true := by kernel_check_true

private theorem part1269_0 : Segment (row1269.fastSlot terminal1269) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1269_4 : Segment (row1269.fastSlot terminal1269) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1269_8 : Segment (row1269.fastSlot terminal1269) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1269_12 : Segment (row1269.fastSlot terminal1269) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1269_16 : Segment (row1269.fastSlot terminal1269) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1269_20 : Segment (row1269.fastSlot terminal1269) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1269_24 : Segment (row1269.fastSlot terminal1269) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1269_28 : Segment (row1269.fastSlot terminal1269) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1269_32 : Segment (row1269.fastSlot terminal1269) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1269_36 : Segment (row1269.fastSlot terminal1269) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1269_40 : Segment (row1269.fastSlot terminal1269) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1269_44 : Segment (row1269.fastSlot terminal1269) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1269_48 : Segment (row1269.fastSlot terminal1269) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1269_52 : Segment (row1269.fastSlot terminal1269) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1269_56 : Segment (row1269.fastSlot terminal1269) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1269_60 : Segment (row1269.fastSlot terminal1269) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1269 : row1269.run terminal1269 = true :=
  row1269.run_of_fast_segment (by decide) terminal1269 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1269_0 part1269_4) (combine part1269_8 part1269_12)) (combine (combine part1269_16 part1269_20) (combine part1269_24 part1269_28))) (combine (combine (combine part1269_32 part1269_36) (combine part1269_40 part1269_44)) (combine (combine part1269_48 part1269_52) (combine part1269_56 part1269_60))))

end Levine.RankThreeLowCharts
