import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1061 (_ : Nat) (_ : List Nat) := false

theorem tags1061 : row1061.agrees = true := by kernel_check_true

private theorem part1061_0 : Segment (row1061.fastSlot terminal1061) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1061_4 : Segment (row1061.fastSlot terminal1061) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1061_8 : Segment (row1061.fastSlot terminal1061) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1061_12 : Segment (row1061.fastSlot terminal1061) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1061_16 : Segment (row1061.fastSlot terminal1061) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1061_20 : Segment (row1061.fastSlot terminal1061) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1061_24 : Segment (row1061.fastSlot terminal1061) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1061_28 : Segment (row1061.fastSlot terminal1061) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1061_32 : Segment (row1061.fastSlot terminal1061) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1061_36 : Segment (row1061.fastSlot terminal1061) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1061_40 : Segment (row1061.fastSlot terminal1061) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1061_44 : Segment (row1061.fastSlot terminal1061) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1061_48 : Segment (row1061.fastSlot terminal1061) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1061_52 : Segment (row1061.fastSlot terminal1061) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1061_56 : Segment (row1061.fastSlot terminal1061) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1061_60 : Segment (row1061.fastSlot terminal1061) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1061 : row1061.run terminal1061 = true :=
  row1061.run_of_fast_segment (by decide) terminal1061 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1061_0 part1061_4) (combine part1061_8 part1061_12)) (combine (combine part1061_16 part1061_20) (combine part1061_24 part1061_28))) (combine (combine (combine part1061_32 part1061_36) (combine part1061_40 part1061_44)) (combine (combine part1061_48 part1061_52) (combine part1061_56 part1061_60))))

end Levine.RankThreeLowCharts
