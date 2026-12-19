import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data53

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1391 (_ : Nat) (_ : List Nat) := false

theorem tags1391 : row1391.agrees = true := by kernel_check_true

private theorem part1391_0 : Segment (row1391.fastSlot terminal1391) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1391_4 : Segment (row1391.fastSlot terminal1391) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1391_8 : Segment (row1391.fastSlot terminal1391) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1391_12 : Segment (row1391.fastSlot terminal1391) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1391_16 : Segment (row1391.fastSlot terminal1391) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1391_20 : Segment (row1391.fastSlot terminal1391) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1391_24 : Segment (row1391.fastSlot terminal1391) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1391_28 : Segment (row1391.fastSlot terminal1391) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1391_32 : Segment (row1391.fastSlot terminal1391) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1391_36 : Segment (row1391.fastSlot terminal1391) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1391_40 : Segment (row1391.fastSlot terminal1391) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1391_44 : Segment (row1391.fastSlot terminal1391) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1391_48 : Segment (row1391.fastSlot terminal1391) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1391_52 : Segment (row1391.fastSlot terminal1391) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1391_56 : Segment (row1391.fastSlot terminal1391) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1391_60 : Segment (row1391.fastSlot terminal1391) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1391 : row1391.run terminal1391 = true :=
  row1391.run_of_fast_segment (by decide) terminal1391 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1391_0 part1391_4) (combine part1391_8 part1391_12)) (combine (combine part1391_16 part1391_20) (combine part1391_24 part1391_28))) (combine (combine (combine part1391_32 part1391_36) (combine part1391_40 part1391_44)) (combine (combine part1391_48 part1391_52) (combine part1391_56 part1391_60))))

end Levine.RankThreeLowCharts
