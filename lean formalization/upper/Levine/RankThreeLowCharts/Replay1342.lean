import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data52

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1342 (_ : Nat) (_ : List Nat) := false

theorem tags1342 : row1342.agrees = true := by kernel_check_true

private theorem part1342_0 : Segment (row1342.fastSlot terminal1342) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1342_4 : Segment (row1342.fastSlot terminal1342) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1342_8 : Segment (row1342.fastSlot terminal1342) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1342_12 : Segment (row1342.fastSlot terminal1342) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1342_16 : Segment (row1342.fastSlot terminal1342) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1342_20 : Segment (row1342.fastSlot terminal1342) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1342_24 : Segment (row1342.fastSlot terminal1342) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1342_28 : Segment (row1342.fastSlot terminal1342) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1342_32 : Segment (row1342.fastSlot terminal1342) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1342_36 : Segment (row1342.fastSlot terminal1342) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1342_40 : Segment (row1342.fastSlot terminal1342) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1342_44 : Segment (row1342.fastSlot terminal1342) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1342_48 : Segment (row1342.fastSlot terminal1342) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1342_52 : Segment (row1342.fastSlot terminal1342) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1342_56 : Segment (row1342.fastSlot terminal1342) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1342_60 : Segment (row1342.fastSlot terminal1342) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1342 : row1342.run terminal1342 = true :=
  row1342.run_of_fast_segment (by decide) terminal1342 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1342_0 part1342_4) (combine part1342_8 part1342_12)) (combine (combine part1342_16 part1342_20) (combine part1342_24 part1342_28))) (combine (combine (combine part1342_32 part1342_36) (combine part1342_40 part1342_44)) (combine (combine part1342_48 part1342_52) (combine part1342_56 part1342_60))))

end Levine.RankThreeLowCharts
