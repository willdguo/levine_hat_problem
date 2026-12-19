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

def terminal1075 (_ : Nat) (s : List Nat) := index1075.lookupStars (RankThreeLowData.stars 1075) s

theorem tags1075 : row1075.agrees = true := by kernel_check_true

private theorem part1075_0 : Segment (row1075.fastSlot terminal1075) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1075_4 : Segment (row1075.fastSlot terminal1075) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1075_8 : Segment (row1075.fastSlot terminal1075) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1075_12 : Segment (row1075.fastSlot terminal1075) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1075_16 : Segment (row1075.fastSlot terminal1075) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1075_20 : Segment (row1075.fastSlot terminal1075) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1075_24 : Segment (row1075.fastSlot terminal1075) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1075_28 : Segment (row1075.fastSlot terminal1075) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1075_32 : Segment (row1075.fastSlot terminal1075) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1075_36 : Segment (row1075.fastSlot terminal1075) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1075_40 : Segment (row1075.fastSlot terminal1075) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1075_44 : Segment (row1075.fastSlot terminal1075) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1075_48 : Segment (row1075.fastSlot terminal1075) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1075_52 : Segment (row1075.fastSlot terminal1075) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1075_56 : Segment (row1075.fastSlot terminal1075) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1075_60 : Segment (row1075.fastSlot terminal1075) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1075 : row1075.run terminal1075 = true :=
  row1075.run_of_fast_segment (by decide) terminal1075 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1075_0 part1075_4) (combine part1075_8 part1075_12)) (combine (combine part1075_16 part1075_20) (combine part1075_24 part1075_28))) (combine (combine (combine part1075_32 part1075_36) (combine part1075_40 part1075_44)) (combine (combine part1075_48 part1075_52) (combine part1075_56 part1075_60))))

end Levine.RankThreeLowCharts
