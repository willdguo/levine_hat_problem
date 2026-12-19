import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data47

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1117 (_ : Nat) (_ : List Nat) := false

theorem tags1117 : row1117.agrees = true := by kernel_check_true

private theorem part1117_0 : Segment (row1117.fastSlot terminal1117) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1117_4 : Segment (row1117.fastSlot terminal1117) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1117_8 : Segment (row1117.fastSlot terminal1117) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1117_12 : Segment (row1117.fastSlot terminal1117) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1117_16 : Segment (row1117.fastSlot terminal1117) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1117_20 : Segment (row1117.fastSlot terminal1117) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1117_24 : Segment (row1117.fastSlot terminal1117) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1117_28 : Segment (row1117.fastSlot terminal1117) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1117_32 : Segment (row1117.fastSlot terminal1117) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1117_36 : Segment (row1117.fastSlot terminal1117) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1117_40 : Segment (row1117.fastSlot terminal1117) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1117_44 : Segment (row1117.fastSlot terminal1117) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1117_48 : Segment (row1117.fastSlot terminal1117) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1117_52 : Segment (row1117.fastSlot terminal1117) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1117_56 : Segment (row1117.fastSlot terminal1117) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1117_60 : Segment (row1117.fastSlot terminal1117) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1117 : row1117.run terminal1117 = true :=
  row1117.run_of_fast_segment (by decide) terminal1117 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1117_0 part1117_4) (combine part1117_8 part1117_12)) (combine (combine part1117_16 part1117_20) (combine part1117_24 part1117_28))) (combine (combine (combine part1117_32 part1117_36) (combine part1117_40 part1117_44)) (combine (combine part1117_48 part1117_52) (combine part1117_56 part1117_60))))

end Levine.RankThreeLowCharts
