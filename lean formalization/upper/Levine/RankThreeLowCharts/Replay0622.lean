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

def terminal622 (_ : Nat) (s : List Nat) := index622.lookupStars (RankThreeLowData.stars 622) s

theorem tags622 : row622.agrees = true := by kernel_check_true

private theorem part622_0 : Segment (row622.fastSlot terminal622) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part622_4 : Segment (row622.fastSlot terminal622) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part622_8 : Segment (row622.fastSlot terminal622) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part622_12 : Segment (row622.fastSlot terminal622) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part622_16 : Segment (row622.fastSlot terminal622) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part622_20 : Segment (row622.fastSlot terminal622) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part622_24 : Segment (row622.fastSlot terminal622) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part622_28 : Segment (row622.fastSlot terminal622) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part622_32 : Segment (row622.fastSlot terminal622) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part622_36 : Segment (row622.fastSlot terminal622) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part622_40 : Segment (row622.fastSlot terminal622) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part622_44 : Segment (row622.fastSlot terminal622) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part622_48 : Segment (row622.fastSlot terminal622) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part622_52 : Segment (row622.fastSlot terminal622) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part622_56 : Segment (row622.fastSlot terminal622) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part622_60 : Segment (row622.fastSlot terminal622) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay622 : row622.run terminal622 = true :=
  row622.run_of_fast_segment (by decide) terminal622 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part622_0 part622_4) (combine part622_8 part622_12)) (combine (combine part622_16 part622_20) (combine part622_24 part622_28))) (combine (combine (combine part622_32 part622_36) (combine part622_40 part622_44)) (combine (combine part622_48 part622_52) (combine part622_56 part622_60))))

end Levine.RankThreeLowCharts
