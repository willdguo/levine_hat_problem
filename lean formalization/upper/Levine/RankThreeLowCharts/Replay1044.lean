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

def terminal1044 (_ : Nat) (s : List Nat) := index1044.lookupStars (RankThreeLowData.stars 1044) s

theorem tags1044 : row1044.agrees = true := by kernel_check_true

private theorem part1044_0 : Segment (row1044.fastSlot terminal1044) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1044_4 : Segment (row1044.fastSlot terminal1044) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1044_8 : Segment (row1044.fastSlot terminal1044) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1044_12 : Segment (row1044.fastSlot terminal1044) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1044_16 : Segment (row1044.fastSlot terminal1044) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1044_20 : Segment (row1044.fastSlot terminal1044) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1044_24 : Segment (row1044.fastSlot terminal1044) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1044_28 : Segment (row1044.fastSlot terminal1044) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1044_32 : Segment (row1044.fastSlot terminal1044) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1044_36 : Segment (row1044.fastSlot terminal1044) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1044_40 : Segment (row1044.fastSlot terminal1044) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1044_44 : Segment (row1044.fastSlot terminal1044) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1044_48 : Segment (row1044.fastSlot terminal1044) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1044_52 : Segment (row1044.fastSlot terminal1044) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1044_56 : Segment (row1044.fastSlot terminal1044) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1044_60 : Segment (row1044.fastSlot terminal1044) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1044 : row1044.run terminal1044 = true :=
  row1044.run_of_fast_segment (by decide) terminal1044 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1044_0 part1044_4) (combine part1044_8 part1044_12)) (combine (combine part1044_16 part1044_20) (combine part1044_24 part1044_28))) (combine (combine (combine part1044_32 part1044_36) (combine part1044_40 part1044_44)) (combine (combine part1044_48 part1044_52) (combine part1044_56 part1044_60))))

end Levine.RankThreeLowCharts
