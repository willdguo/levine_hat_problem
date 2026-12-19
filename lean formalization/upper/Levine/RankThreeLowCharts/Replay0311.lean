import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal311 (_ : Nat) (s : List Nat) := index311.lookupStars (RankThreeLowData.stars 311) s

theorem tags311 : row311.agrees = true := by kernel_check_true

private theorem part311_0 : Segment (row311.fastSlot terminal311) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part311_4 : Segment (row311.fastSlot terminal311) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part311_8 : Segment (row311.fastSlot terminal311) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part311_12 : Segment (row311.fastSlot terminal311) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part311_16 : Segment (row311.fastSlot terminal311) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part311_20 : Segment (row311.fastSlot terminal311) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part311_24 : Segment (row311.fastSlot terminal311) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part311_28 : Segment (row311.fastSlot terminal311) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part311_32 : Segment (row311.fastSlot terminal311) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part311_36 : Segment (row311.fastSlot terminal311) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part311_40 : Segment (row311.fastSlot terminal311) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part311_44 : Segment (row311.fastSlot terminal311) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part311_48 : Segment (row311.fastSlot terminal311) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part311_52 : Segment (row311.fastSlot terminal311) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part311_56 : Segment (row311.fastSlot terminal311) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part311_60 : Segment (row311.fastSlot terminal311) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay311 : row311.run terminal311 = true :=
  row311.run_of_fast_segment (by decide) terminal311 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part311_0 part311_4) (combine part311_8 part311_12)) (combine (combine part311_16 part311_20) (combine part311_24 part311_28))) (combine (combine (combine part311_32 part311_36) (combine part311_40 part311_44)) (combine (combine part311_48 part311_52) (combine part311_56 part311_60))))

end Levine.RankThreeLowCharts
