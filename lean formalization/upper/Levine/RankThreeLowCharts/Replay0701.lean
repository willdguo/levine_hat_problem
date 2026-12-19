import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal701 (_ : Nat) (s : List Nat) := index701.lookupStars (RankThreeLowData.stars 701) s

theorem tags701 : row701.agrees = true := by kernel_check_true

private theorem part701_0 : Segment (row701.fastSlot terminal701) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part701_4 : Segment (row701.fastSlot terminal701) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part701_8 : Segment (row701.fastSlot terminal701) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part701_12 : Segment (row701.fastSlot terminal701) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part701_16 : Segment (row701.fastSlot terminal701) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part701_20 : Segment (row701.fastSlot terminal701) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part701_24 : Segment (row701.fastSlot terminal701) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part701_28 : Segment (row701.fastSlot terminal701) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part701_32 : Segment (row701.fastSlot terminal701) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part701_36 : Segment (row701.fastSlot terminal701) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part701_40 : Segment (row701.fastSlot terminal701) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part701_44 : Segment (row701.fastSlot terminal701) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part701_48 : Segment (row701.fastSlot terminal701) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part701_52 : Segment (row701.fastSlot terminal701) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part701_56 : Segment (row701.fastSlot terminal701) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part701_60 : Segment (row701.fastSlot terminal701) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay701 : row701.run terminal701 = true :=
  row701.run_of_fast_segment (by decide) terminal701 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part701_0 part701_4) (combine part701_8 part701_12)) (combine (combine part701_16 part701_20) (combine part701_24 part701_28))) (combine (combine (combine part701_32 part701_36) (combine part701_40 part701_44)) (combine (combine part701_48 part701_52) (combine part701_56 part701_60))))

end Levine.RankThreeLowCharts
