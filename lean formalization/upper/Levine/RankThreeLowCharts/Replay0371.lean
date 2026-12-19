import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data22
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal371 (_ : Nat) (s : List Nat) := index371.lookupStars (RankThreeLowData.stars 371) s

theorem tags371 : row371.agrees = true := by kernel_check_true

private theorem part371_0 : Segment (row371.fastSlot terminal371) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part371_4 : Segment (row371.fastSlot terminal371) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part371_8 : Segment (row371.fastSlot terminal371) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part371_12 : Segment (row371.fastSlot terminal371) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part371_16 : Segment (row371.fastSlot terminal371) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part371_20 : Segment (row371.fastSlot terminal371) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part371_24 : Segment (row371.fastSlot terminal371) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part371_28 : Segment (row371.fastSlot terminal371) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part371_32 : Segment (row371.fastSlot terminal371) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part371_36 : Segment (row371.fastSlot terminal371) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part371_40 : Segment (row371.fastSlot terminal371) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part371_44 : Segment (row371.fastSlot terminal371) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part371_48 : Segment (row371.fastSlot terminal371) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part371_52 : Segment (row371.fastSlot terminal371) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part371_56 : Segment (row371.fastSlot terminal371) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part371_60 : Segment (row371.fastSlot terminal371) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay371 : row371.run terminal371 = true :=
  row371.run_of_fast_segment (by decide) terminal371 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part371_0 part371_4) (combine part371_8 part371_12)) (combine (combine part371_16 part371_20) (combine part371_24 part371_28))) (combine (combine (combine part371_32 part371_36) (combine part371_40 part371_44)) (combine (combine part371_48 part371_52) (combine part371_56 part371_60))))

end Levine.RankThreeLowCharts
