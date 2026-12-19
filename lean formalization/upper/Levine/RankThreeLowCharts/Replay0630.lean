import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal630 (_ : Nat) (s : List Nat) := index630.lookupStars (RankThreeLowData.stars 630) s

theorem tags630 : row630.agrees = true := by kernel_check_true

private theorem part630_0 : Segment (row630.fastSlot terminal630) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part630_4 : Segment (row630.fastSlot terminal630) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part630_8 : Segment (row630.fastSlot terminal630) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part630_12 : Segment (row630.fastSlot terminal630) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part630_16 : Segment (row630.fastSlot terminal630) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part630_20 : Segment (row630.fastSlot terminal630) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part630_24 : Segment (row630.fastSlot terminal630) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part630_28 : Segment (row630.fastSlot terminal630) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part630_32 : Segment (row630.fastSlot terminal630) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part630_36 : Segment (row630.fastSlot terminal630) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part630_40 : Segment (row630.fastSlot terminal630) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part630_44 : Segment (row630.fastSlot terminal630) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part630_48 : Segment (row630.fastSlot terminal630) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part630_52 : Segment (row630.fastSlot terminal630) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part630_56 : Segment (row630.fastSlot terminal630) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part630_60 : Segment (row630.fastSlot terminal630) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay630 : row630.run terminal630 = true :=
  row630.run_of_fast_segment (by decide) terminal630 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part630_0 part630_4) (combine part630_8 part630_12)) (combine (combine part630_16 part630_20) (combine part630_24 part630_28))) (combine (combine (combine part630_32 part630_36) (combine part630_40 part630_44)) (combine (combine part630_48 part630_52) (combine part630_56 part630_60))))

end Levine.RankThreeLowCharts
