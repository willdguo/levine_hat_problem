import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data52

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1328 (_ : Nat) (_ : List Nat) := false

theorem tags1328 : row1328.agrees = true := by kernel_check_true

private theorem part1328_0 : Segment (row1328.fastSlot terminal1328) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1328_4 : Segment (row1328.fastSlot terminal1328) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1328_8 : Segment (row1328.fastSlot terminal1328) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1328_12 : Segment (row1328.fastSlot terminal1328) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1328_16 : Segment (row1328.fastSlot terminal1328) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1328_20 : Segment (row1328.fastSlot terminal1328) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1328_24 : Segment (row1328.fastSlot terminal1328) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1328_28 : Segment (row1328.fastSlot terminal1328) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1328_32 : Segment (row1328.fastSlot terminal1328) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1328_36 : Segment (row1328.fastSlot terminal1328) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1328_40 : Segment (row1328.fastSlot terminal1328) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1328_44 : Segment (row1328.fastSlot terminal1328) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1328_48 : Segment (row1328.fastSlot terminal1328) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1328_52 : Segment (row1328.fastSlot terminal1328) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1328_56 : Segment (row1328.fastSlot terminal1328) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1328_60 : Segment (row1328.fastSlot terminal1328) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1328 : row1328.run terminal1328 = true :=
  row1328.run_of_fast_segment (by decide) terminal1328 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1328_0 part1328_4) (combine part1328_8 part1328_12)) (combine (combine part1328_16 part1328_20) (combine part1328_24 part1328_28))) (combine (combine (combine part1328_32 part1328_36) (combine part1328_40 part1328_44)) (combine (combine part1328_48 part1328_52) (combine part1328_56 part1328_60))))

end Levine.RankThreeLowCharts
