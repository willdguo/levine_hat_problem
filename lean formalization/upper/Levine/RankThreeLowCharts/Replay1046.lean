import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1046 (_ : Nat) (_ : List Nat) := false

theorem tags1046 : row1046.agrees = true := by kernel_check_true

private theorem part1046_0 : Segment (row1046.fastSlot terminal1046) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1046_4 : Segment (row1046.fastSlot terminal1046) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1046_8 : Segment (row1046.fastSlot terminal1046) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1046_12 : Segment (row1046.fastSlot terminal1046) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1046_16 : Segment (row1046.fastSlot terminal1046) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1046_20 : Segment (row1046.fastSlot terminal1046) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1046_24 : Segment (row1046.fastSlot terminal1046) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1046_28 : Segment (row1046.fastSlot terminal1046) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1046_32 : Segment (row1046.fastSlot terminal1046) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1046_36 : Segment (row1046.fastSlot terminal1046) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1046_40 : Segment (row1046.fastSlot terminal1046) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1046_44 : Segment (row1046.fastSlot terminal1046) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1046_48 : Segment (row1046.fastSlot terminal1046) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1046_52 : Segment (row1046.fastSlot terminal1046) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1046_56 : Segment (row1046.fastSlot terminal1046) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1046_60 : Segment (row1046.fastSlot terminal1046) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1046 : row1046.run terminal1046 = true :=
  row1046.run_of_fast_segment (by decide) terminal1046 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1046_0 part1046_4) (combine part1046_8 part1046_12)) (combine (combine part1046_16 part1046_20) (combine part1046_24 part1046_28))) (combine (combine (combine part1046_32 part1046_36) (combine part1046_40 part1046_44)) (combine (combine part1046_48 part1046_52) (combine part1046_56 part1046_60))))

end Levine.RankThreeLowCharts
