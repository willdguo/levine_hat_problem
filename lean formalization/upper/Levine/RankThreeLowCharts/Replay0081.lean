import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal81 (_ : Nat) (s : List Nat) := index81.lookupStars (RankThreeLowData.stars 81) s

theorem tags81 : row81.agrees = true := by kernel_check_true

private theorem part81_0 : Segment (row81.fastSlot terminal81) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part81_4 : Segment (row81.fastSlot terminal81) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part81_8 : Segment (row81.fastSlot terminal81) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part81_12 : Segment (row81.fastSlot terminal81) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part81_16 : Segment (row81.fastSlot terminal81) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part81_20 : Segment (row81.fastSlot terminal81) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part81_24 : Segment (row81.fastSlot terminal81) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part81_28 : Segment (row81.fastSlot terminal81) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part81_32 : Segment (row81.fastSlot terminal81) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part81_36 : Segment (row81.fastSlot terminal81) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part81_40 : Segment (row81.fastSlot terminal81) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part81_44 : Segment (row81.fastSlot terminal81) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part81_48 : Segment (row81.fastSlot terminal81) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part81_52 : Segment (row81.fastSlot terminal81) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part81_56 : Segment (row81.fastSlot terminal81) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part81_60 : Segment (row81.fastSlot terminal81) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay81 : row81.run terminal81 = true :=
  row81.run_of_fast_segment (by decide) terminal81 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part81_0 part81_4) (combine part81_8 part81_12)) (combine (combine part81_16 part81_20) (combine part81_24 part81_28))) (combine (combine (combine part81_32 part81_36) (combine part81_40 part81_44)) (combine (combine part81_48 part81_52) (combine part81_56 part81_60))))

end Levine.RankThreeLowCharts
