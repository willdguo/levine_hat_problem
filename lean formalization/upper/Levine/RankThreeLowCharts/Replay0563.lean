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

def terminal563 (_ : Nat) (s : List Nat) := index563.lookupStars (RankThreeLowData.stars 563) s

theorem tags563 : row563.agrees = true := by kernel_check_true

private theorem part563_0 : Segment (row563.fastSlot terminal563) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part563_4 : Segment (row563.fastSlot terminal563) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part563_8 : Segment (row563.fastSlot terminal563) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part563_12 : Segment (row563.fastSlot terminal563) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part563_16 : Segment (row563.fastSlot terminal563) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part563_20 : Segment (row563.fastSlot terminal563) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part563_24 : Segment (row563.fastSlot terminal563) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part563_28 : Segment (row563.fastSlot terminal563) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part563_32 : Segment (row563.fastSlot terminal563) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part563_36 : Segment (row563.fastSlot terminal563) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part563_40 : Segment (row563.fastSlot terminal563) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part563_44 : Segment (row563.fastSlot terminal563) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part563_48 : Segment (row563.fastSlot terminal563) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part563_52 : Segment (row563.fastSlot terminal563) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part563_56 : Segment (row563.fastSlot terminal563) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part563_60 : Segment (row563.fastSlot terminal563) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay563 : row563.run terminal563 = true :=
  row563.run_of_fast_segment (by decide) terminal563 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part563_0 part563_4) (combine part563_8 part563_12)) (combine (combine part563_16 part563_20) (combine part563_24 part563_28))) (combine (combine (combine part563_32 part563_36) (combine part563_40 part563_44)) (combine (combine part563_48 part563_52) (combine part563_56 part563_60))))

end Levine.RankThreeLowCharts
