import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1208 (_ : Nat) (s : List Nat) := index1208.lookupStars (RankThreeLowData.stars 1208) s

theorem tags1208 : row1208.agrees = true := by kernel_check_true

private theorem part1208_0 : Segment (row1208.fastSlot terminal1208) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1208_4 : Segment (row1208.fastSlot terminal1208) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1208_8 : Segment (row1208.fastSlot terminal1208) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1208_12 : Segment (row1208.fastSlot terminal1208) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1208_16 : Segment (row1208.fastSlot terminal1208) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1208_20 : Segment (row1208.fastSlot terminal1208) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1208_24 : Segment (row1208.fastSlot terminal1208) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1208_28 : Segment (row1208.fastSlot terminal1208) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1208_32 : Segment (row1208.fastSlot terminal1208) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1208_36 : Segment (row1208.fastSlot terminal1208) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1208_40 : Segment (row1208.fastSlot terminal1208) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1208_44 : Segment (row1208.fastSlot terminal1208) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1208_48 : Segment (row1208.fastSlot terminal1208) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1208_52 : Segment (row1208.fastSlot terminal1208) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1208_56 : Segment (row1208.fastSlot terminal1208) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1208_60 : Segment (row1208.fastSlot terminal1208) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1208 : row1208.run terminal1208 = true :=
  row1208.run_of_fast_segment (by decide) terminal1208 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1208_0 part1208_4) (combine part1208_8 part1208_12)) (combine (combine part1208_16 part1208_20) (combine part1208_24 part1208_28))) (combine (combine (combine part1208_32 part1208_36) (combine part1208_40 part1208_44)) (combine (combine part1208_48 part1208_52) (combine part1208_56 part1208_60))))

end Levine.RankThreeLowCharts
