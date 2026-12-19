import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data50
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal1248 (_ : Nat) (s : List Nat) := index1248.lookupStars (RankThreeLowData.stars 1248) s

theorem tags1248 : row1248.agrees = true := by kernel_check_true

private theorem part1248_0 : Segment (row1248.fastSlot terminal1248) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part1248_4 : Segment (row1248.fastSlot terminal1248) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part1248_8 : Segment (row1248.fastSlot terminal1248) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part1248_12 : Segment (row1248.fastSlot terminal1248) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part1248_16 : Segment (row1248.fastSlot terminal1248) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part1248_20 : Segment (row1248.fastSlot terminal1248) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part1248_24 : Segment (row1248.fastSlot terminal1248) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part1248_28 : Segment (row1248.fastSlot terminal1248) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part1248_32 : Segment (row1248.fastSlot terminal1248) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part1248_36 : Segment (row1248.fastSlot terminal1248) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part1248_40 : Segment (row1248.fastSlot terminal1248) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part1248_44 : Segment (row1248.fastSlot terminal1248) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part1248_48 : Segment (row1248.fastSlot terminal1248) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part1248_52 : Segment (row1248.fastSlot terminal1248) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part1248_56 : Segment (row1248.fastSlot terminal1248) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part1248_60 : Segment (row1248.fastSlot terminal1248) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay1248 : row1248.run terminal1248 = true :=
  row1248.run_of_fast_segment (by decide) terminal1248 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part1248_0 part1248_4) (combine part1248_8 part1248_12)) (combine (combine part1248_16 part1248_20) (combine part1248_24 part1248_28))) (combine (combine (combine part1248_32 part1248_36) (combine part1248_40 part1248_44)) (combine (combine part1248_48 part1248_52) (combine part1248_56 part1248_60))))

end Levine.RankThreeLowCharts
