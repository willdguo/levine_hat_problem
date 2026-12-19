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

def terminal473 (_ : Nat) (s : List Nat) := index473.lookupStars (RankThreeLowData.stars 473) s

theorem tags473 : row473.agrees = true := by kernel_check_true

private theorem part473_0 : Segment (row473.fastSlot terminal473) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part473_4 : Segment (row473.fastSlot terminal473) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part473_8 : Segment (row473.fastSlot terminal473) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part473_12 : Segment (row473.fastSlot terminal473) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part473_16 : Segment (row473.fastSlot terminal473) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part473_20 : Segment (row473.fastSlot terminal473) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part473_24 : Segment (row473.fastSlot terminal473) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part473_28 : Segment (row473.fastSlot terminal473) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part473_32 : Segment (row473.fastSlot terminal473) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part473_36 : Segment (row473.fastSlot terminal473) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part473_40 : Segment (row473.fastSlot terminal473) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part473_44 : Segment (row473.fastSlot terminal473) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part473_48 : Segment (row473.fastSlot terminal473) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part473_52 : Segment (row473.fastSlot terminal473) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part473_56 : Segment (row473.fastSlot terminal473) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part473_60 : Segment (row473.fastSlot terminal473) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay473 : row473.run terminal473 = true :=
  row473.run_of_fast_segment (by decide) terminal473 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part473_0 part473_4) (combine part473_8 part473_12)) (combine (combine part473_16 part473_20) (combine part473_24 part473_28))) (combine (combine (combine part473_32 part473_36) (combine part473_40 part473_44)) (combine (combine part473_48 part473_52) (combine part473_56 part473_60))))

end Levine.RankThreeLowCharts
