import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal518 (_ : Nat) (s : List Nat) := index518.lookupStars (RankThreeLowData.stars 518) s

theorem tags518 : row518.agrees = true := by kernel_check_true

private theorem part518_0 : Segment (row518.fastSlot terminal518) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part518_4 : Segment (row518.fastSlot terminal518) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part518_8 : Segment (row518.fastSlot terminal518) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part518_12 : Segment (row518.fastSlot terminal518) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part518_16 : Segment (row518.fastSlot terminal518) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part518_20 : Segment (row518.fastSlot terminal518) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part518_24 : Segment (row518.fastSlot terminal518) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part518_28 : Segment (row518.fastSlot terminal518) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part518_32 : Segment (row518.fastSlot terminal518) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part518_36 : Segment (row518.fastSlot terminal518) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part518_40 : Segment (row518.fastSlot terminal518) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part518_44 : Segment (row518.fastSlot terminal518) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part518_48 : Segment (row518.fastSlot terminal518) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part518_52 : Segment (row518.fastSlot terminal518) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part518_56 : Segment (row518.fastSlot terminal518) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part518_60 : Segment (row518.fastSlot terminal518) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay518 : row518.run terminal518 = true :=
  row518.run_of_fast_segment (by decide) terminal518 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part518_0 part518_4) (combine part518_8 part518_12)) (combine (combine part518_16 part518_20) (combine part518_24 part518_28))) (combine (combine (combine part518_32 part518_36) (combine part518_40 part518_44)) (combine (combine part518_48 part518_52) (combine part518_56 part518_60))))

end Levine.RankThreeLowCharts
