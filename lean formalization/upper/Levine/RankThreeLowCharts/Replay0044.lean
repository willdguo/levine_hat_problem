import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal44 (_ : Nat) (s : List Nat) := index44.lookupStars (RankThreeLowData.stars 44) s

theorem tags44 : row44.agrees = true := by kernel_check_true

private theorem part44_0 : Segment (row44.fastSlot terminal44) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part44_4 : Segment (row44.fastSlot terminal44) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part44_8 : Segment (row44.fastSlot terminal44) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part44_12 : Segment (row44.fastSlot terminal44) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part44_16 : Segment (row44.fastSlot terminal44) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part44_20 : Segment (row44.fastSlot terminal44) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part44_24 : Segment (row44.fastSlot terminal44) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part44_28 : Segment (row44.fastSlot terminal44) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part44_32 : Segment (row44.fastSlot terminal44) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part44_36 : Segment (row44.fastSlot terminal44) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part44_40 : Segment (row44.fastSlot terminal44) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part44_44 : Segment (row44.fastSlot terminal44) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part44_48 : Segment (row44.fastSlot terminal44) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part44_52 : Segment (row44.fastSlot terminal44) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part44_56 : Segment (row44.fastSlot terminal44) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part44_60 : Segment (row44.fastSlot terminal44) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay44 : row44.run terminal44 = true :=
  row44.run_of_fast_segment (by decide) terminal44 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part44_0 part44_4) (combine part44_8 part44_12)) (combine (combine part44_16 part44_20) (combine part44_24 part44_28))) (combine (combine (combine part44_32 part44_36) (combine part44_40 part44_44)) (combine (combine part44_48 part44_52) (combine part44_56 part44_60))))

end Levine.RankThreeLowCharts
