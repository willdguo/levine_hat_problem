import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data49
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1194 (_ : Nat) (s : List Nat) := index1194.lookupStars (RankThreeLowData.stars 1194) s

theorem tags1194 : row1194.agrees = true := by kernel_check_true

private theorem part1194_0 : Segment (row1194.fastSlot terminal1194) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1194_4 : Segment (row1194.fastSlot terminal1194) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1194_8 : Segment (row1194.fastSlot terminal1194) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1194_12 : Segment (row1194.fastSlot terminal1194) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1194_16 : Segment (row1194.fastSlot terminal1194) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1194_20 : Segment (row1194.fastSlot terminal1194) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1194_24 : Segment (row1194.fastSlot terminal1194) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1194_28 : Segment (row1194.fastSlot terminal1194) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1194_32 : Segment (row1194.fastSlot terminal1194) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1194_36 : Segment (row1194.fastSlot terminal1194) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1194_40 : Segment (row1194.fastSlot terminal1194) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1194_44 : Segment (row1194.fastSlot terminal1194) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1194_48 : Segment (row1194.fastSlot terminal1194) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1194_52 : Segment (row1194.fastSlot terminal1194) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1194_56 : Segment (row1194.fastSlot terminal1194) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1194_60 : Segment (row1194.fastSlot terminal1194) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1194 : row1194.run terminal1194 = true :=
  row1194.run_of_fast_segment (by decide) terminal1194 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1194_0 part1194_4) (combine part1194_8 part1194_12)) (combine (combine part1194_16 part1194_20) (combine part1194_24 part1194_28))) (combine (combine (combine part1194_32 part1194_36) (combine part1194_40 part1194_44)) (combine (combine part1194_48 part1194_52) (combine part1194_56 part1194_60))))

end Levine.RankThreeLowCharts
