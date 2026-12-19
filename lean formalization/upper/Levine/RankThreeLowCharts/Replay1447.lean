import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data53

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1447 (_ : Nat) (_ : List Nat) := false

theorem tags1447 : row1447.agrees = true := by kernel_check_true

private theorem part1447_0 : Segment (row1447.fastSlot terminal1447) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1447_4 : Segment (row1447.fastSlot terminal1447) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1447_8 : Segment (row1447.fastSlot terminal1447) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1447_12 : Segment (row1447.fastSlot terminal1447) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1447_16 : Segment (row1447.fastSlot terminal1447) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1447_20 : Segment (row1447.fastSlot terminal1447) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1447_24 : Segment (row1447.fastSlot terminal1447) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1447_28 : Segment (row1447.fastSlot terminal1447) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1447_32 : Segment (row1447.fastSlot terminal1447) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1447_36 : Segment (row1447.fastSlot terminal1447) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1447_40 : Segment (row1447.fastSlot terminal1447) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1447_44 : Segment (row1447.fastSlot terminal1447) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1447_48 : Segment (row1447.fastSlot terminal1447) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1447_52 : Segment (row1447.fastSlot terminal1447) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1447_56 : Segment (row1447.fastSlot terminal1447) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1447_60 : Segment (row1447.fastSlot terminal1447) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1447 : row1447.run terminal1447 = true :=
  row1447.run_of_fast_segment (by decide) terminal1447 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1447_0 part1447_4) (combine part1447_8 part1447_12)) (combine (combine part1447_16 part1447_20) (combine part1447_24 part1447_28))) (combine (combine (combine part1447_32 part1447_36) (combine part1447_40 part1447_44)) (combine (combine part1447_48 part1447_52) (combine part1447_56 part1447_60))))

end Levine.RankThreeLowCharts
