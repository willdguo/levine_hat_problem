import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data47
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1118 (_ : Nat) (s : List Nat) := index1118.lookupStars (RankThreeLowData.stars 1118) s

theorem tags1118 : row1118.agrees = true := by kernel_check_true

private theorem part1118_0 : Segment (row1118.fastSlot terminal1118) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1118_4 : Segment (row1118.fastSlot terminal1118) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1118_8 : Segment (row1118.fastSlot terminal1118) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1118_12 : Segment (row1118.fastSlot terminal1118) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1118_16 : Segment (row1118.fastSlot terminal1118) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1118_20 : Segment (row1118.fastSlot terminal1118) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1118_24 : Segment (row1118.fastSlot terminal1118) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1118_28 : Segment (row1118.fastSlot terminal1118) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1118_32 : Segment (row1118.fastSlot terminal1118) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1118_36 : Segment (row1118.fastSlot terminal1118) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1118_40 : Segment (row1118.fastSlot terminal1118) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1118_44 : Segment (row1118.fastSlot terminal1118) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1118_48 : Segment (row1118.fastSlot terminal1118) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1118_52 : Segment (row1118.fastSlot terminal1118) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1118_56 : Segment (row1118.fastSlot terminal1118) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1118_60 : Segment (row1118.fastSlot terminal1118) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1118 : row1118.run terminal1118 = true :=
  row1118.run_of_fast_segment (by decide) terminal1118 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1118_0 part1118_4) (combine part1118_8 part1118_12)) (combine (combine part1118_16 part1118_20) (combine part1118_24 part1118_28))) (combine (combine (combine part1118_32 part1118_36) (combine part1118_40 part1118_44)) (combine (combine part1118_48 part1118_52) (combine part1118_56 part1118_60))))

end Levine.RankThreeLowCharts
