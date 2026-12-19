import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal904 (_ : Nat) (s : List Nat) := index904.lookupStars (RankThreeLowData.stars 904) s

theorem tags904 : row904.agrees = true := by kernel_check_true

private theorem part904_0 : Segment (row904.fastSlot terminal904) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part904_4 : Segment (row904.fastSlot terminal904) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part904_8 : Segment (row904.fastSlot terminal904) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part904_12 : Segment (row904.fastSlot terminal904) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part904_16 : Segment (row904.fastSlot terminal904) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part904_20 : Segment (row904.fastSlot terminal904) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part904_24 : Segment (row904.fastSlot terminal904) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part904_28 : Segment (row904.fastSlot terminal904) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part904_32 : Segment (row904.fastSlot terminal904) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part904_36 : Segment (row904.fastSlot terminal904) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part904_40 : Segment (row904.fastSlot terminal904) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part904_44 : Segment (row904.fastSlot terminal904) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part904_48 : Segment (row904.fastSlot terminal904) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part904_52 : Segment (row904.fastSlot terminal904) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part904_56 : Segment (row904.fastSlot terminal904) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part904_60 : Segment (row904.fastSlot terminal904) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay904 : row904.run terminal904 = true :=
  row904.run_of_fast_segment (by decide) terminal904 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part904_0 part904_4) (combine part904_8 part904_12)) (combine (combine part904_16 part904_20) (combine part904_24 part904_28))) (combine (combine (combine part904_32 part904_36) (combine part904_40 part904_44)) (combine (combine part904_48 part904_52) (combine part904_56 part904_60))))

end Levine.RankThreeLowCharts
