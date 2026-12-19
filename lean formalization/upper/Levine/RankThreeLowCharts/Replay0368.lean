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

def terminal368 (_ : Nat) (s : List Nat) := index368.lookupStars (RankThreeLowData.stars 368) s

theorem tags368 : row368.agrees = true := by kernel_check_true

private theorem part368_0 : Segment (row368.fastSlot terminal368) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part368_4 : Segment (row368.fastSlot terminal368) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part368_8 : Segment (row368.fastSlot terminal368) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part368_12 : Segment (row368.fastSlot terminal368) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part368_16 : Segment (row368.fastSlot terminal368) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part368_20 : Segment (row368.fastSlot terminal368) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part368_24 : Segment (row368.fastSlot terminal368) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part368_28 : Segment (row368.fastSlot terminal368) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part368_32 : Segment (row368.fastSlot terminal368) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part368_36 : Segment (row368.fastSlot terminal368) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part368_40 : Segment (row368.fastSlot terminal368) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part368_44 : Segment (row368.fastSlot terminal368) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part368_48 : Segment (row368.fastSlot terminal368) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part368_52 : Segment (row368.fastSlot terminal368) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part368_56 : Segment (row368.fastSlot terminal368) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part368_60 : Segment (row368.fastSlot terminal368) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay368 : row368.run terminal368 = true :=
  row368.run_of_fast_segment (by decide) terminal368 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part368_0 part368_4) (combine part368_8 part368_12)) (combine (combine part368_16 part368_20) (combine part368_24 part368_28))) (combine (combine (combine part368_32 part368_36) (combine part368_40 part368_44)) (combine (combine part368_48 part368_52) (combine part368_56 part368_60))))

end Levine.RankThreeLowCharts
