import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal552 (_ : Nat) (s : List Nat) := index552.lookupStars (RankThreeLowData.stars 552) s

theorem tags552 : row552.agrees = true := by kernel_check_true

private theorem part552_0 : Segment (row552.fastSlot terminal552) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part552_4 : Segment (row552.fastSlot terminal552) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part552_8 : Segment (row552.fastSlot terminal552) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part552_12 : Segment (row552.fastSlot terminal552) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part552_16 : Segment (row552.fastSlot terminal552) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part552_20 : Segment (row552.fastSlot terminal552) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part552_24 : Segment (row552.fastSlot terminal552) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part552_28 : Segment (row552.fastSlot terminal552) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part552_32 : Segment (row552.fastSlot terminal552) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part552_36 : Segment (row552.fastSlot terminal552) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part552_40 : Segment (row552.fastSlot terminal552) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part552_44 : Segment (row552.fastSlot terminal552) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part552_48 : Segment (row552.fastSlot terminal552) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part552_52 : Segment (row552.fastSlot terminal552) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part552_56 : Segment (row552.fastSlot terminal552) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part552_60 : Segment (row552.fastSlot terminal552) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay552 : row552.run terminal552 = true :=
  row552.run_of_fast_segment (by decide) terminal552 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part552_0 part552_4) (combine part552_8 part552_12)) (combine (combine part552_16 part552_20) (combine part552_24 part552_28))) (combine (combine (combine part552_32 part552_36) (combine part552_40 part552_44)) (combine (combine part552_48 part552_52) (combine part552_56 part552_60))))

end Levine.RankThreeLowCharts
