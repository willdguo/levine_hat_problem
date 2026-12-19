import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1199 (_ : Nat) (_ : List Nat) := false

theorem tags1199 : row1199.agrees = true := by kernel_check_true

private theorem part1199_0 : Segment (row1199.fastSlot terminal1199) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1199_4 : Segment (row1199.fastSlot terminal1199) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1199_8 : Segment (row1199.fastSlot terminal1199) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1199_12 : Segment (row1199.fastSlot terminal1199) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1199_16 : Segment (row1199.fastSlot terminal1199) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1199_20 : Segment (row1199.fastSlot terminal1199) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1199_24 : Segment (row1199.fastSlot terminal1199) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1199_28 : Segment (row1199.fastSlot terminal1199) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1199_32 : Segment (row1199.fastSlot terminal1199) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1199_36 : Segment (row1199.fastSlot terminal1199) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1199_40 : Segment (row1199.fastSlot terminal1199) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1199_44 : Segment (row1199.fastSlot terminal1199) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1199_48 : Segment (row1199.fastSlot terminal1199) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1199_52 : Segment (row1199.fastSlot terminal1199) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1199_56 : Segment (row1199.fastSlot terminal1199) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1199_60 : Segment (row1199.fastSlot terminal1199) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1199 : row1199.run terminal1199 = true :=
  row1199.run_of_fast_segment (by decide) terminal1199 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1199_0 part1199_4) (combine part1199_8 part1199_12)) (combine (combine part1199_16 part1199_20) (combine part1199_24 part1199_28))) (combine (combine (combine part1199_32 part1199_36) (combine part1199_40 part1199_44)) (combine (combine part1199_48 part1199_52) (combine part1199_56 part1199_60))))

end Levine.RankThreeLowCharts
