import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal571 (_ : Nat) (s : List Nat) := index571.lookupStars (RankThreeLowData.stars 571) s

theorem tags571 : row571.agrees = true := by kernel_check_true

private theorem part571_0 : Segment (row571.fastSlot terminal571) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part571_4 : Segment (row571.fastSlot terminal571) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part571_8 : Segment (row571.fastSlot terminal571) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part571_12 : Segment (row571.fastSlot terminal571) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part571_16 : Segment (row571.fastSlot terminal571) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part571_20 : Segment (row571.fastSlot terminal571) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part571_24 : Segment (row571.fastSlot terminal571) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part571_28 : Segment (row571.fastSlot terminal571) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part571_32 : Segment (row571.fastSlot terminal571) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part571_36 : Segment (row571.fastSlot terminal571) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part571_40 : Segment (row571.fastSlot terminal571) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part571_44 : Segment (row571.fastSlot terminal571) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part571_48 : Segment (row571.fastSlot terminal571) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part571_52 : Segment (row571.fastSlot terminal571) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part571_56 : Segment (row571.fastSlot terminal571) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part571_60 : Segment (row571.fastSlot terminal571) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay571 : row571.run terminal571 = true :=
  row571.run_of_fast_segment (by decide) terminal571 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part571_0 part571_4) (combine part571_8 part571_12)) (combine (combine part571_16 part571_20) (combine part571_24 part571_28))) (combine (combine (combine part571_32 part571_36) (combine part571_40 part571_44)) (combine (combine part571_48 part571_52) (combine part571_56 part571_60))))

end Levine.RankThreeLowCharts
