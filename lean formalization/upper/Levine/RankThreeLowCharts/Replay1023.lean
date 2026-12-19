import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data44

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1023 (_ : Nat) (_ : List Nat) := false

theorem tags1023 : row1023.agrees = true := by kernel_check_true

private theorem part1023_0 : Segment (row1023.fastSlot terminal1023) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1023_4 : Segment (row1023.fastSlot terminal1023) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1023_8 : Segment (row1023.fastSlot terminal1023) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1023_12 : Segment (row1023.fastSlot terminal1023) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1023_16 : Segment (row1023.fastSlot terminal1023) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1023_20 : Segment (row1023.fastSlot terminal1023) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1023_24 : Segment (row1023.fastSlot terminal1023) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1023_28 : Segment (row1023.fastSlot terminal1023) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1023_32 : Segment (row1023.fastSlot terminal1023) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1023_36 : Segment (row1023.fastSlot terminal1023) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1023_40 : Segment (row1023.fastSlot terminal1023) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1023_44 : Segment (row1023.fastSlot terminal1023) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1023_48 : Segment (row1023.fastSlot terminal1023) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1023_52 : Segment (row1023.fastSlot terminal1023) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1023_56 : Segment (row1023.fastSlot terminal1023) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1023_60 : Segment (row1023.fastSlot terminal1023) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1023 : row1023.run terminal1023 = true :=
  row1023.run_of_fast_segment (by decide) terminal1023 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1023_0 part1023_4) (combine part1023_8 part1023_12)) (combine (combine part1023_16 part1023_20) (combine part1023_24 part1023_28))) (combine (combine (combine part1023_32 part1023_36) (combine part1023_40 part1023_44)) (combine (combine part1023_48 part1023_52) (combine part1023_56 part1023_60))))

end Levine.RankThreeLowCharts
