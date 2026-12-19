import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data54

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1480 (_ : Nat) (_ : List Nat) := false

theorem tags1480 : row1480.agrees = true := by kernel_check_true

private theorem part1480_0 : Segment (row1480.fastSlot terminal1480) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1480_4 : Segment (row1480.fastSlot terminal1480) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1480_8 : Segment (row1480.fastSlot terminal1480) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1480_12 : Segment (row1480.fastSlot terminal1480) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1480_16 : Segment (row1480.fastSlot terminal1480) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1480_20 : Segment (row1480.fastSlot terminal1480) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1480_24 : Segment (row1480.fastSlot terminal1480) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1480_28 : Segment (row1480.fastSlot terminal1480) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1480_32 : Segment (row1480.fastSlot terminal1480) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1480_36 : Segment (row1480.fastSlot terminal1480) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1480_40 : Segment (row1480.fastSlot terminal1480) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1480_44 : Segment (row1480.fastSlot terminal1480) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1480_48 : Segment (row1480.fastSlot terminal1480) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1480_52 : Segment (row1480.fastSlot terminal1480) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1480_56 : Segment (row1480.fastSlot terminal1480) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1480_60 : Segment (row1480.fastSlot terminal1480) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1480 : row1480.run terminal1480 = true :=
  row1480.run_of_fast_segment (by decide) terminal1480 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1480_0 part1480_4) (combine part1480_8 part1480_12)) (combine (combine part1480_16 part1480_20) (combine part1480_24 part1480_28))) (combine (combine (combine part1480_32 part1480_36) (combine part1480_40 part1480_44)) (combine (combine part1480_48 part1480_52) (combine part1480_56 part1480_60))))

end Levine.RankThreeLowCharts
