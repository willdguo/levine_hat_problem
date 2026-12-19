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

def terminal1472 (_ : Nat) (s : List Nat) := index1472.lookupStars (RankThreeLowData.stars 1472) s

theorem tags1472 : row1472.agrees = true := by kernel_check_true

private theorem part1472_0 : Segment (row1472.fastSlot terminal1472) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1472_4 : Segment (row1472.fastSlot terminal1472) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1472_8 : Segment (row1472.fastSlot terminal1472) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1472_12 : Segment (row1472.fastSlot terminal1472) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1472_16 : Segment (row1472.fastSlot terminal1472) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1472_20 : Segment (row1472.fastSlot terminal1472) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1472_24 : Segment (row1472.fastSlot terminal1472) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1472_28 : Segment (row1472.fastSlot terminal1472) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1472_32 : Segment (row1472.fastSlot terminal1472) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1472_36 : Segment (row1472.fastSlot terminal1472) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1472_40 : Segment (row1472.fastSlot terminal1472) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1472_44 : Segment (row1472.fastSlot terminal1472) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1472_48 : Segment (row1472.fastSlot terminal1472) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1472_52 : Segment (row1472.fastSlot terminal1472) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1472_56 : Segment (row1472.fastSlot terminal1472) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1472_60 : Segment (row1472.fastSlot terminal1472) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1472 : row1472.run terminal1472 = true :=
  row1472.run_of_fast_segment (by decide) terminal1472 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1472_0 part1472_4) (combine part1472_8 part1472_12)) (combine (combine part1472_16 part1472_20) (combine part1472_24 part1472_28))) (combine (combine (combine part1472_32 part1472_36) (combine part1472_40 part1472_44)) (combine (combine part1472_48 part1472_52) (combine part1472_56 part1472_60))))

end Levine.RankThreeLowCharts
