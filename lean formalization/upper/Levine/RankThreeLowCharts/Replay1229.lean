import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1229 (_ : Nat) (_ : List Nat) := false

theorem tags1229 : row1229.agrees = true := by kernel_check_true

private theorem part1229_0 : Segment (row1229.fastSlot terminal1229) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1229_4 : Segment (row1229.fastSlot terminal1229) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1229_8 : Segment (row1229.fastSlot terminal1229) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1229_12 : Segment (row1229.fastSlot terminal1229) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1229_16 : Segment (row1229.fastSlot terminal1229) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1229_20 : Segment (row1229.fastSlot terminal1229) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1229_24 : Segment (row1229.fastSlot terminal1229) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1229_28 : Segment (row1229.fastSlot terminal1229) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1229_32 : Segment (row1229.fastSlot terminal1229) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1229_36 : Segment (row1229.fastSlot terminal1229) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1229_40 : Segment (row1229.fastSlot terminal1229) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1229_44 : Segment (row1229.fastSlot terminal1229) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1229_48 : Segment (row1229.fastSlot terminal1229) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1229_52 : Segment (row1229.fastSlot terminal1229) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1229_56 : Segment (row1229.fastSlot terminal1229) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1229_60 : Segment (row1229.fastSlot terminal1229) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1229 : row1229.run terminal1229 = true :=
  row1229.run_of_fast_segment (by decide) terminal1229 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1229_0 part1229_4) (combine part1229_8 part1229_12)) (combine (combine part1229_16 part1229_20) (combine part1229_24 part1229_28))) (combine (combine (combine part1229_32 part1229_36) (combine part1229_40 part1229_44)) (combine (combine part1229_48 part1229_52) (combine part1229_56 part1229_60))))

end Levine.RankThreeLowCharts
