import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal484 (_ : Nat) (s : List Nat) := index484.lookupStars (RankThreeLowData.stars 484) s

theorem tags484 : row484.agrees = true := by kernel_check_true

private theorem part484_0 : Segment (row484.fastSlot terminal484) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part484_4 : Segment (row484.fastSlot terminal484) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part484_8 : Segment (row484.fastSlot terminal484) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part484_12 : Segment (row484.fastSlot terminal484) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part484_16 : Segment (row484.fastSlot terminal484) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part484_20 : Segment (row484.fastSlot terminal484) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part484_24 : Segment (row484.fastSlot terminal484) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part484_28 : Segment (row484.fastSlot terminal484) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part484_32 : Segment (row484.fastSlot terminal484) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part484_36 : Segment (row484.fastSlot terminal484) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part484_40 : Segment (row484.fastSlot terminal484) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part484_44 : Segment (row484.fastSlot terminal484) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part484_48 : Segment (row484.fastSlot terminal484) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part484_52 : Segment (row484.fastSlot terminal484) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part484_56 : Segment (row484.fastSlot terminal484) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part484_60 : Segment (row484.fastSlot terminal484) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay484 : row484.run terminal484 = true :=
  row484.run_of_fast_segment (by decide) terminal484 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part484_0 part484_4) (combine part484_8 part484_12)) (combine (combine part484_16 part484_20) (combine part484_24 part484_28))) (combine (combine (combine part484_32 part484_36) (combine part484_40 part484_44)) (combine (combine part484_48 part484_52) (combine part484_56 part484_60))))

end Levine.RankThreeLowCharts
