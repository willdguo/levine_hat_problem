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

def terminal1152 (_ : Nat) (s : List Nat) := index1152.lookupStars (RankThreeLowData.stars 1152) s

theorem tags1152 : row1152.agrees = true := by kernel_check_true

private theorem part1152_0 : Segment (row1152.fastSlot terminal1152) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1152_4 : Segment (row1152.fastSlot terminal1152) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1152_8 : Segment (row1152.fastSlot terminal1152) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1152_12 : Segment (row1152.fastSlot terminal1152) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1152_16 : Segment (row1152.fastSlot terminal1152) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1152_20 : Segment (row1152.fastSlot terminal1152) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1152_24 : Segment (row1152.fastSlot terminal1152) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1152_28 : Segment (row1152.fastSlot terminal1152) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1152_32 : Segment (row1152.fastSlot terminal1152) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1152_36 : Segment (row1152.fastSlot terminal1152) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1152_40 : Segment (row1152.fastSlot terminal1152) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1152_44 : Segment (row1152.fastSlot terminal1152) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1152_48 : Segment (row1152.fastSlot terminal1152) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1152_52 : Segment (row1152.fastSlot terminal1152) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1152_56 : Segment (row1152.fastSlot terminal1152) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1152_60 : Segment (row1152.fastSlot terminal1152) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1152 : row1152.run terminal1152 = true :=
  row1152.run_of_fast_segment (by decide) terminal1152 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1152_0 part1152_4) (combine part1152_8 part1152_12)) (combine (combine part1152_16 part1152_20) (combine part1152_24 part1152_28))) (combine (combine (combine part1152_32 part1152_36) (combine part1152_40 part1152_44)) (combine (combine part1152_48 part1152_52) (combine part1152_56 part1152_60))))

end Levine.RankThreeLowCharts
