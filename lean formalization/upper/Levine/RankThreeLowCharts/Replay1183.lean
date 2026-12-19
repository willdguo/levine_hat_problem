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

def terminal1183 (_ : Nat) (s : List Nat) := index1183.lookupStars (RankThreeLowData.stars 1183) s

theorem tags1183 : row1183.agrees = true := by kernel_check_true

private theorem part1183_0 : Segment (row1183.fastSlot terminal1183) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1183_4 : Segment (row1183.fastSlot terminal1183) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1183_8 : Segment (row1183.fastSlot terminal1183) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1183_12 : Segment (row1183.fastSlot terminal1183) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1183_16 : Segment (row1183.fastSlot terminal1183) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1183_20 : Segment (row1183.fastSlot terminal1183) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1183_24 : Segment (row1183.fastSlot terminal1183) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1183_28 : Segment (row1183.fastSlot terminal1183) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1183_32 : Segment (row1183.fastSlot terminal1183) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1183_36 : Segment (row1183.fastSlot terminal1183) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1183_40 : Segment (row1183.fastSlot terminal1183) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1183_44 : Segment (row1183.fastSlot terminal1183) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1183_48 : Segment (row1183.fastSlot terminal1183) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1183_52 : Segment (row1183.fastSlot terminal1183) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1183_56 : Segment (row1183.fastSlot terminal1183) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1183_60 : Segment (row1183.fastSlot terminal1183) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1183 : row1183.run terminal1183 = true :=
  row1183.run_of_fast_segment (by decide) terminal1183 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1183_0 part1183_4) (combine part1183_8 part1183_12)) (combine (combine part1183_16 part1183_20) (combine part1183_24 part1183_28))) (combine (combine (combine part1183_32 part1183_36) (combine part1183_40 part1183_44)) (combine (combine part1183_48 part1183_52) (combine part1183_56 part1183_60))))

end Levine.RankThreeLowCharts
