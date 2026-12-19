import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data48

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1121 (_ : Nat) (_ : List Nat) := false

theorem tags1121 : row1121.agrees = true := by kernel_check_true

private theorem part1121_0 : Segment (row1121.fastSlot terminal1121) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1121_4 : Segment (row1121.fastSlot terminal1121) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1121_8 : Segment (row1121.fastSlot terminal1121) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1121_12 : Segment (row1121.fastSlot terminal1121) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1121_16 : Segment (row1121.fastSlot terminal1121) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1121_20 : Segment (row1121.fastSlot terminal1121) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1121_24 : Segment (row1121.fastSlot terminal1121) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1121_28 : Segment (row1121.fastSlot terminal1121) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1121_32 : Segment (row1121.fastSlot terminal1121) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1121_36 : Segment (row1121.fastSlot terminal1121) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1121_40 : Segment (row1121.fastSlot terminal1121) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1121_44 : Segment (row1121.fastSlot terminal1121) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1121_48 : Segment (row1121.fastSlot terminal1121) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1121_52 : Segment (row1121.fastSlot terminal1121) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1121_56 : Segment (row1121.fastSlot terminal1121) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1121_60 : Segment (row1121.fastSlot terminal1121) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1121 : row1121.run terminal1121 = true :=
  row1121.run_of_fast_segment (by decide) terminal1121 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1121_0 part1121_4) (combine part1121_8 part1121_12)) (combine (combine part1121_16 part1121_20) (combine part1121_24 part1121_28))) (combine (combine (combine part1121_32 part1121_36) (combine part1121_40 part1121_44)) (combine (combine part1121_48 part1121_52) (combine part1121_56 part1121_60))))

end Levine.RankThreeLowCharts
