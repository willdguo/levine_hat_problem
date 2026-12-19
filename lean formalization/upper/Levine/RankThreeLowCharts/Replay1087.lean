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

def terminal1087 (_ : Nat) (s : List Nat) := index1087.lookupStars (RankThreeLowData.stars 1087) s

theorem tags1087 : row1087.agrees = true := by kernel_check_true

private theorem part1087_0 : Segment (row1087.fastSlot terminal1087) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1087_4 : Segment (row1087.fastSlot terminal1087) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1087_8 : Segment (row1087.fastSlot terminal1087) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1087_12 : Segment (row1087.fastSlot terminal1087) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1087_16 : Segment (row1087.fastSlot terminal1087) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1087_20 : Segment (row1087.fastSlot terminal1087) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1087_24 : Segment (row1087.fastSlot terminal1087) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1087_28 : Segment (row1087.fastSlot terminal1087) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1087_32 : Segment (row1087.fastSlot terminal1087) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1087_36 : Segment (row1087.fastSlot terminal1087) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1087_40 : Segment (row1087.fastSlot terminal1087) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1087_44 : Segment (row1087.fastSlot terminal1087) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1087_48 : Segment (row1087.fastSlot terminal1087) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1087_52 : Segment (row1087.fastSlot terminal1087) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1087_56 : Segment (row1087.fastSlot terminal1087) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1087_60 : Segment (row1087.fastSlot terminal1087) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1087 : row1087.run terminal1087 = true :=
  row1087.run_of_fast_segment (by decide) terminal1087 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1087_0 part1087_4) (combine part1087_8 part1087_12)) (combine (combine part1087_16 part1087_20) (combine part1087_24 part1087_28))) (combine (combine (combine part1087_32 part1087_36) (combine part1087_40 part1087_44)) (combine (combine part1087_48 part1087_52) (combine part1087_56 part1087_60))))

end Levine.RankThreeLowCharts
