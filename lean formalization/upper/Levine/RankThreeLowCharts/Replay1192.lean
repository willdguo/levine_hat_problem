import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1192 (_ : Nat) (_ : List Nat) := false

theorem tags1192 : row1192.agrees = true := by kernel_check_true

private theorem part1192_0 : Segment (row1192.fastSlot terminal1192) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1192_4 : Segment (row1192.fastSlot terminal1192) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1192_8 : Segment (row1192.fastSlot terminal1192) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1192_12 : Segment (row1192.fastSlot terminal1192) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1192_16 : Segment (row1192.fastSlot terminal1192) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1192_20 : Segment (row1192.fastSlot terminal1192) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1192_24 : Segment (row1192.fastSlot terminal1192) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1192_28 : Segment (row1192.fastSlot terminal1192) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1192_32 : Segment (row1192.fastSlot terminal1192) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1192_36 : Segment (row1192.fastSlot terminal1192) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1192_40 : Segment (row1192.fastSlot terminal1192) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1192_44 : Segment (row1192.fastSlot terminal1192) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1192_48 : Segment (row1192.fastSlot terminal1192) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1192_52 : Segment (row1192.fastSlot terminal1192) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1192_56 : Segment (row1192.fastSlot terminal1192) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1192_60 : Segment (row1192.fastSlot terminal1192) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1192 : row1192.run terminal1192 = true :=
  row1192.run_of_fast_segment (by decide) terminal1192 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1192_0 part1192_4) (combine part1192_8 part1192_12)) (combine (combine part1192_16 part1192_20) (combine part1192_24 part1192_28))) (combine (combine (combine part1192_32 part1192_36) (combine part1192_40 part1192_44)) (combine (combine part1192_48 part1192_52) (combine part1192_56 part1192_60))))

end Levine.RankThreeLowCharts
