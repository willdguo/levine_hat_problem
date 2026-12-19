import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data46
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1049 (_ : Nat) (s : List Nat) := index1049.lookupStars (RankThreeLowData.stars 1049) s

theorem tags1049 : row1049.agrees = true := by kernel_check_true

private theorem part1049_0 : Segment (row1049.fastSlot terminal1049) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1049_4 : Segment (row1049.fastSlot terminal1049) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1049_8 : Segment (row1049.fastSlot terminal1049) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1049_12 : Segment (row1049.fastSlot terminal1049) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1049_16 : Segment (row1049.fastSlot terminal1049) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1049_20 : Segment (row1049.fastSlot terminal1049) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1049_24 : Segment (row1049.fastSlot terminal1049) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1049_28 : Segment (row1049.fastSlot terminal1049) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1049_32 : Segment (row1049.fastSlot terminal1049) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1049_36 : Segment (row1049.fastSlot terminal1049) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1049_40 : Segment (row1049.fastSlot terminal1049) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1049_44 : Segment (row1049.fastSlot terminal1049) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1049_48 : Segment (row1049.fastSlot terminal1049) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1049_52 : Segment (row1049.fastSlot terminal1049) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1049_56 : Segment (row1049.fastSlot terminal1049) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1049_60 : Segment (row1049.fastSlot terminal1049) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1049 : row1049.run terminal1049 = true :=
  row1049.run_of_fast_segment (by decide) terminal1049 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1049_0 part1049_4) (combine part1049_8 part1049_12)) (combine (combine part1049_16 part1049_20) (combine part1049_24 part1049_28))) (combine (combine (combine part1049_32 part1049_36) (combine part1049_40 part1049_44)) (combine (combine part1049_48 part1049_52) (combine part1049_56 part1049_60))))

end Levine.RankThreeLowCharts
