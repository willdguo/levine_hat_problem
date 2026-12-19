import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data54
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1514 (_ : Nat) (s : List Nat) := index1514.lookupStars (RankThreeLowData.stars 1514) s

theorem tags1514 : row1514.agrees = true := by kernel_check_true

private theorem part1514_0 : Segment (row1514.fastSlot terminal1514) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1514_4 : Segment (row1514.fastSlot terminal1514) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1514_8 : Segment (row1514.fastSlot terminal1514) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1514_12 : Segment (row1514.fastSlot terminal1514) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1514_16 : Segment (row1514.fastSlot terminal1514) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1514_20 : Segment (row1514.fastSlot terminal1514) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1514_24 : Segment (row1514.fastSlot terminal1514) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1514_28 : Segment (row1514.fastSlot terminal1514) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1514_32 : Segment (row1514.fastSlot terminal1514) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1514_36 : Segment (row1514.fastSlot terminal1514) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1514_40 : Segment (row1514.fastSlot terminal1514) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1514_44 : Segment (row1514.fastSlot terminal1514) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1514_48 : Segment (row1514.fastSlot terminal1514) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1514_52 : Segment (row1514.fastSlot terminal1514) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1514_56 : Segment (row1514.fastSlot terminal1514) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1514_60 : Segment (row1514.fastSlot terminal1514) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1514 : row1514.run terminal1514 = true :=
  row1514.run_of_fast_segment (by decide) terminal1514 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1514_0 part1514_4) (combine part1514_8 part1514_12)) (combine (combine part1514_16 part1514_20) (combine part1514_24 part1514_28))) (combine (combine (combine part1514_32 part1514_36) (combine part1514_40 part1514_44)) (combine (combine part1514_48 part1514_52) (combine part1514_56 part1514_60))))

end Levine.RankThreeLowCharts
