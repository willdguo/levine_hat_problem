import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data53

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1415 (_ : Nat) (_ : List Nat) := false

theorem tags1415 : row1415.agrees = true := by kernel_check_true

private theorem part1415_0 : Segment (row1415.fastSlot terminal1415) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1415_4 : Segment (row1415.fastSlot terminal1415) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1415_8 : Segment (row1415.fastSlot terminal1415) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1415_12 : Segment (row1415.fastSlot terminal1415) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1415_16 : Segment (row1415.fastSlot terminal1415) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1415_20 : Segment (row1415.fastSlot terminal1415) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1415_24 : Segment (row1415.fastSlot terminal1415) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1415_28 : Segment (row1415.fastSlot terminal1415) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1415_32 : Segment (row1415.fastSlot terminal1415) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1415_36 : Segment (row1415.fastSlot terminal1415) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1415_40 : Segment (row1415.fastSlot terminal1415) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1415_44 : Segment (row1415.fastSlot terminal1415) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1415_48 : Segment (row1415.fastSlot terminal1415) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1415_52 : Segment (row1415.fastSlot terminal1415) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1415_56 : Segment (row1415.fastSlot terminal1415) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1415_60 : Segment (row1415.fastSlot terminal1415) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1415 : row1415.run terminal1415 = true :=
  row1415.run_of_fast_segment (by decide) terminal1415 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1415_0 part1415_4) (combine part1415_8 part1415_12)) (combine (combine part1415_16 part1415_20) (combine part1415_24 part1415_28))) (combine (combine (combine part1415_32 part1415_36) (combine part1415_40 part1415_44)) (combine (combine part1415_48 part1415_52) (combine part1415_56 part1415_60))))

end Levine.RankThreeLowCharts
