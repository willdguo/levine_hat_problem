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

def terminal310 (_ : Nat) (s : List Nat) := index310.lookupStars (RankThreeLowData.stars 310) s

theorem tags310 : row310.agrees = true := by kernel_check_true

private theorem part310_0 : Segment (row310.fastSlot terminal310) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part310_4 : Segment (row310.fastSlot terminal310) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part310_8 : Segment (row310.fastSlot terminal310) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part310_12 : Segment (row310.fastSlot terminal310) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part310_16 : Segment (row310.fastSlot terminal310) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part310_20 : Segment (row310.fastSlot terminal310) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part310_24 : Segment (row310.fastSlot terminal310) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part310_28 : Segment (row310.fastSlot terminal310) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part310_32 : Segment (row310.fastSlot terminal310) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part310_36 : Segment (row310.fastSlot terminal310) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part310_40 : Segment (row310.fastSlot terminal310) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part310_44 : Segment (row310.fastSlot terminal310) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part310_48 : Segment (row310.fastSlot terminal310) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part310_52 : Segment (row310.fastSlot terminal310) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part310_56 : Segment (row310.fastSlot terminal310) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part310_60 : Segment (row310.fastSlot terminal310) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay310 : row310.run terminal310 = true :=
  row310.run_of_fast_segment (by decide) terminal310 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part310_0 part310_4) (combine part310_8 part310_12)) (combine (combine part310_16 part310_20) (combine part310_24 part310_28))) (combine (combine (combine part310_32 part310_36) (combine part310_40 part310_44)) (combine (combine part310_48 part310_52) (combine part310_56 part310_60))))

end Levine.RankThreeLowCharts
