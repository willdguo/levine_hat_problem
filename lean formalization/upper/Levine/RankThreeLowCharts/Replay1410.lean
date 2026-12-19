import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data53
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1410 (_ : Nat) (s : List Nat) := index1410.lookupStars (RankThreeLowData.stars 1410) s

theorem tags1410 : row1410.agrees = true := by kernel_check_true

private theorem part1410_0 : Segment (row1410.fastSlot terminal1410) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1410_4 : Segment (row1410.fastSlot terminal1410) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1410_8 : Segment (row1410.fastSlot terminal1410) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1410_12 : Segment (row1410.fastSlot terminal1410) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1410_16 : Segment (row1410.fastSlot terminal1410) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1410_20 : Segment (row1410.fastSlot terminal1410) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1410_24 : Segment (row1410.fastSlot terminal1410) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1410_28 : Segment (row1410.fastSlot terminal1410) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1410_32 : Segment (row1410.fastSlot terminal1410) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1410_36 : Segment (row1410.fastSlot terminal1410) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1410_40 : Segment (row1410.fastSlot terminal1410) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1410_44 : Segment (row1410.fastSlot terminal1410) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1410_48 : Segment (row1410.fastSlot terminal1410) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1410_52 : Segment (row1410.fastSlot terminal1410) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1410_56 : Segment (row1410.fastSlot terminal1410) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1410_60 : Segment (row1410.fastSlot terminal1410) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1410 : row1410.run terminal1410 = true :=
  row1410.run_of_fast_segment (by decide) terminal1410 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1410_0 part1410_4) (combine part1410_8 part1410_12)) (combine (combine part1410_16 part1410_20) (combine part1410_24 part1410_28))) (combine (combine (combine part1410_32 part1410_36) (combine part1410_40 part1410_44)) (combine (combine part1410_48 part1410_52) (combine part1410_56 part1410_60))))

end Levine.RankThreeLowCharts
