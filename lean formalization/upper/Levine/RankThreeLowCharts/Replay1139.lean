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

def terminal1139 (_ : Nat) (s : List Nat) := index1139.lookupStars (RankThreeLowData.stars 1139) s

theorem tags1139 : row1139.agrees = true := by kernel_check_true

private theorem part1139_0 : Segment (row1139.fastSlot terminal1139) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1139_4 : Segment (row1139.fastSlot terminal1139) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1139_8 : Segment (row1139.fastSlot terminal1139) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1139_12 : Segment (row1139.fastSlot terminal1139) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1139_16 : Segment (row1139.fastSlot terminal1139) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1139_20 : Segment (row1139.fastSlot terminal1139) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1139_24 : Segment (row1139.fastSlot terminal1139) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1139_28 : Segment (row1139.fastSlot terminal1139) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1139_32 : Segment (row1139.fastSlot terminal1139) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1139_36 : Segment (row1139.fastSlot terminal1139) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1139_40 : Segment (row1139.fastSlot terminal1139) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1139_44 : Segment (row1139.fastSlot terminal1139) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1139_48 : Segment (row1139.fastSlot terminal1139) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1139_52 : Segment (row1139.fastSlot terminal1139) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1139_56 : Segment (row1139.fastSlot terminal1139) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1139_60 : Segment (row1139.fastSlot terminal1139) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1139 : row1139.run terminal1139 = true :=
  row1139.run_of_fast_segment (by decide) terminal1139 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1139_0 part1139_4) (combine part1139_8 part1139_12)) (combine (combine part1139_16 part1139_20) (combine part1139_24 part1139_28))) (combine (combine (combine part1139_32 part1139_36) (combine part1139_40 part1139_44)) (combine (combine part1139_48 part1139_52) (combine part1139_56 part1139_60))))

end Levine.RankThreeLowCharts
