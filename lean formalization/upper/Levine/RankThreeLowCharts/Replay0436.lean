import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal436 (_ : Nat) (s : List Nat) := index436.lookupStars (RankThreeLowData.stars 436) s

theorem tags436 : row436.agrees = true := by kernel_check_true

private theorem part436_0 : Segment (row436.fastSlot terminal436) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part436_4 : Segment (row436.fastSlot terminal436) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part436_8 : Segment (row436.fastSlot terminal436) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part436_12 : Segment (row436.fastSlot terminal436) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part436_16 : Segment (row436.fastSlot terminal436) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part436_20 : Segment (row436.fastSlot terminal436) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part436_24 : Segment (row436.fastSlot terminal436) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part436_28 : Segment (row436.fastSlot terminal436) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part436_32 : Segment (row436.fastSlot terminal436) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part436_36 : Segment (row436.fastSlot terminal436) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part436_40 : Segment (row436.fastSlot terminal436) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part436_44 : Segment (row436.fastSlot terminal436) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part436_48 : Segment (row436.fastSlot terminal436) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part436_52 : Segment (row436.fastSlot terminal436) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part436_56 : Segment (row436.fastSlot terminal436) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part436_60 : Segment (row436.fastSlot terminal436) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay436 : row436.run terminal436 = true :=
  row436.run_of_fast_segment (by decide) terminal436 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part436_0 part436_4) (combine part436_8 part436_12)) (combine (combine part436_16 part436_20) (combine part436_24 part436_28))) (combine (combine (combine part436_32 part436_36) (combine part436_40 part436_44)) (combine (combine part436_48 part436_52) (combine part436_56 part436_60))))

end Levine.RankThreeLowCharts
