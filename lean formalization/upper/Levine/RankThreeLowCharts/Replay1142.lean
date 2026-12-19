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

def terminal1142 (_ : Nat) (s : List Nat) := index1142.lookupStars (RankThreeLowData.stars 1142) s

theorem tags1142 : row1142.agrees = true := by kernel_check_true

private theorem part1142_0 : Segment (row1142.fastSlot terminal1142) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1142_4 : Segment (row1142.fastSlot terminal1142) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1142_8 : Segment (row1142.fastSlot terminal1142) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1142_12 : Segment (row1142.fastSlot terminal1142) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1142_16 : Segment (row1142.fastSlot terminal1142) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1142_20 : Segment (row1142.fastSlot terminal1142) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1142_24 : Segment (row1142.fastSlot terminal1142) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1142_28 : Segment (row1142.fastSlot terminal1142) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1142_32 : Segment (row1142.fastSlot terminal1142) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1142_36 : Segment (row1142.fastSlot terminal1142) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1142_40 : Segment (row1142.fastSlot terminal1142) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1142_44 : Segment (row1142.fastSlot terminal1142) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1142_48 : Segment (row1142.fastSlot terminal1142) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1142_52 : Segment (row1142.fastSlot terminal1142) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1142_56 : Segment (row1142.fastSlot terminal1142) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1142_60 : Segment (row1142.fastSlot terminal1142) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1142 : row1142.run terminal1142 = true :=
  row1142.run_of_fast_segment (by decide) terminal1142 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1142_0 part1142_4) (combine part1142_8 part1142_12)) (combine (combine part1142_16 part1142_20) (combine part1142_24 part1142_28))) (combine (combine (combine part1142_32 part1142_36) (combine part1142_40 part1142_44)) (combine (combine part1142_48 part1142_52) (combine part1142_56 part1142_60))))

end Levine.RankThreeLowCharts
