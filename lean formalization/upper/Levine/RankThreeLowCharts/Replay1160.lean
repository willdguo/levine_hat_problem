import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data48
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1160 (_ : Nat) (s : List Nat) := index1160.lookupStars (RankThreeLowData.stars 1160) s

theorem tags1160 : row1160.agrees = true := by kernel_check_true

private theorem part1160_0 : Segment (row1160.fastSlot terminal1160) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1160_4 : Segment (row1160.fastSlot terminal1160) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1160_8 : Segment (row1160.fastSlot terminal1160) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1160_12 : Segment (row1160.fastSlot terminal1160) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1160_16 : Segment (row1160.fastSlot terminal1160) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1160_20 : Segment (row1160.fastSlot terminal1160) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1160_24 : Segment (row1160.fastSlot terminal1160) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1160_28 : Segment (row1160.fastSlot terminal1160) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1160_32 : Segment (row1160.fastSlot terminal1160) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1160_36 : Segment (row1160.fastSlot terminal1160) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1160_40 : Segment (row1160.fastSlot terminal1160) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1160_44 : Segment (row1160.fastSlot terminal1160) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1160_48 : Segment (row1160.fastSlot terminal1160) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1160_52 : Segment (row1160.fastSlot terminal1160) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1160_56 : Segment (row1160.fastSlot terminal1160) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1160_60 : Segment (row1160.fastSlot terminal1160) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1160 : row1160.run terminal1160 = true :=
  row1160.run_of_fast_segment (by decide) terminal1160 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1160_0 part1160_4) (combine part1160_8 part1160_12)) (combine (combine part1160_16 part1160_20) (combine part1160_24 part1160_28))) (combine (combine (combine part1160_32 part1160_36) (combine part1160_40 part1160_44)) (combine (combine part1160_48 part1160_52) (combine part1160_56 part1160_60))))

end Levine.RankThreeLowCharts
