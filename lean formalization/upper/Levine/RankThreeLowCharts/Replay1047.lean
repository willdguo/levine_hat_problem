import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1047 (_ : Nat) (_ : List Nat) := false

theorem tags1047 : row1047.agrees = true := by kernel_check_true

private theorem part1047_0 : Segment (row1047.fastSlot terminal1047) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1047_4 : Segment (row1047.fastSlot terminal1047) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1047_8 : Segment (row1047.fastSlot terminal1047) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1047_12 : Segment (row1047.fastSlot terminal1047) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1047_16 : Segment (row1047.fastSlot terminal1047) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1047_20 : Segment (row1047.fastSlot terminal1047) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1047_24 : Segment (row1047.fastSlot terminal1047) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1047_28 : Segment (row1047.fastSlot terminal1047) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1047_32 : Segment (row1047.fastSlot terminal1047) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1047_36 : Segment (row1047.fastSlot terminal1047) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1047_40 : Segment (row1047.fastSlot terminal1047) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1047_44 : Segment (row1047.fastSlot terminal1047) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1047_48 : Segment (row1047.fastSlot terminal1047) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1047_52 : Segment (row1047.fastSlot terminal1047) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1047_56 : Segment (row1047.fastSlot terminal1047) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1047_60 : Segment (row1047.fastSlot terminal1047) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1047 : row1047.run terminal1047 = true :=
  row1047.run_of_fast_segment (by decide) terminal1047 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1047_0 part1047_4) (combine part1047_8 part1047_12)) (combine (combine part1047_16 part1047_20) (combine part1047_24 part1047_28))) (combine (combine (combine part1047_32 part1047_36) (combine part1047_40 part1047_44)) (combine (combine part1047_48 part1047_52) (combine part1047_56 part1047_60))))

end Levine.RankThreeLowCharts
