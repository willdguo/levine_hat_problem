import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data52
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1327 (_ : Nat) (s : List Nat) := index1327.lookupStars (RankThreeLowData.stars 1327) s

theorem tags1327 : row1327.agrees = true := by kernel_check_true

private theorem part1327_0 : Segment (row1327.fastSlot terminal1327) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1327_4 : Segment (row1327.fastSlot terminal1327) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1327_8 : Segment (row1327.fastSlot terminal1327) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1327_12 : Segment (row1327.fastSlot terminal1327) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1327_16 : Segment (row1327.fastSlot terminal1327) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1327_20 : Segment (row1327.fastSlot terminal1327) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1327_24 : Segment (row1327.fastSlot terminal1327) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1327_28 : Segment (row1327.fastSlot terminal1327) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1327_32 : Segment (row1327.fastSlot terminal1327) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1327_36 : Segment (row1327.fastSlot terminal1327) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1327_40 : Segment (row1327.fastSlot terminal1327) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1327_44 : Segment (row1327.fastSlot terminal1327) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1327_48 : Segment (row1327.fastSlot terminal1327) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1327_52 : Segment (row1327.fastSlot terminal1327) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1327_56 : Segment (row1327.fastSlot terminal1327) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1327_60 : Segment (row1327.fastSlot terminal1327) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1327 : row1327.run terminal1327 = true :=
  row1327.run_of_fast_segment (by decide) terminal1327 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1327_0 part1327_4) (combine part1327_8 part1327_12)) (combine (combine part1327_16 part1327_20) (combine part1327_24 part1327_28))) (combine (combine (combine part1327_32 part1327_36) (combine part1327_40 part1327_44)) (combine (combine part1327_48 part1327_52) (combine part1327_56 part1327_60))))

end Levine.RankThreeLowCharts
