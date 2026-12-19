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

def terminal1165 (_ : Nat) (s : List Nat) := index1165.lookupStars (RankThreeLowData.stars 1165) s

theorem tags1165 : row1165.agrees = true := by kernel_check_true

private theorem part1165_0 : Segment (row1165.fastSlot terminal1165) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1165_4 : Segment (row1165.fastSlot terminal1165) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1165_8 : Segment (row1165.fastSlot terminal1165) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1165_12 : Segment (row1165.fastSlot terminal1165) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1165_16 : Segment (row1165.fastSlot terminal1165) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1165_20 : Segment (row1165.fastSlot terminal1165) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1165_24 : Segment (row1165.fastSlot terminal1165) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1165_28 : Segment (row1165.fastSlot terminal1165) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1165_32 : Segment (row1165.fastSlot terminal1165) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1165_36 : Segment (row1165.fastSlot terminal1165) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1165_40 : Segment (row1165.fastSlot terminal1165) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1165_44 : Segment (row1165.fastSlot terminal1165) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1165_48 : Segment (row1165.fastSlot terminal1165) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1165_52 : Segment (row1165.fastSlot terminal1165) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1165_56 : Segment (row1165.fastSlot terminal1165) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1165_60 : Segment (row1165.fastSlot terminal1165) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1165 : row1165.run terminal1165 = true :=
  row1165.run_of_fast_segment (by decide) terminal1165 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1165_0 part1165_4) (combine part1165_8 part1165_12)) (combine (combine part1165_16 part1165_20) (combine part1165_24 part1165_28))) (combine (combine (combine part1165_32 part1165_36) (combine part1165_40 part1165_44)) (combine (combine part1165_48 part1165_52) (combine part1165_56 part1165_60))))

end Levine.RankThreeLowCharts
