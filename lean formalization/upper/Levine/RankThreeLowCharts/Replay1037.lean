import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data45
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1037 (_ : Nat) (s : List Nat) := index1037.lookupStars (RankThreeLowData.stars 1037) s

theorem tags1037 : row1037.agrees = true := by kernel_check_true

private theorem part1037_0 : Segment (row1037.fastSlot terminal1037) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1037_4 : Segment (row1037.fastSlot terminal1037) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1037_8 : Segment (row1037.fastSlot terminal1037) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1037_12 : Segment (row1037.fastSlot terminal1037) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1037_16 : Segment (row1037.fastSlot terminal1037) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1037_20 : Segment (row1037.fastSlot terminal1037) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1037_24 : Segment (row1037.fastSlot terminal1037) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1037_28 : Segment (row1037.fastSlot terminal1037) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1037_32 : Segment (row1037.fastSlot terminal1037) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1037_36 : Segment (row1037.fastSlot terminal1037) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1037_40 : Segment (row1037.fastSlot terminal1037) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1037_44 : Segment (row1037.fastSlot terminal1037) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1037_48 : Segment (row1037.fastSlot terminal1037) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1037_52 : Segment (row1037.fastSlot terminal1037) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1037_56 : Segment (row1037.fastSlot terminal1037) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1037_60 : Segment (row1037.fastSlot terminal1037) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1037 : row1037.run terminal1037 = true :=
  row1037.run_of_fast_segment (by decide) terminal1037 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1037_0 part1037_4) (combine part1037_8 part1037_12)) (combine (combine part1037_16 part1037_20) (combine part1037_24 part1037_28))) (combine (combine (combine part1037_32 part1037_36) (combine part1037_40 part1037_44)) (combine (combine part1037_48 part1037_52) (combine part1037_56 part1037_60))))

end Levine.RankThreeLowCharts
