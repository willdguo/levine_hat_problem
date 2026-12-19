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

def terminal707 (_ : Nat) (s : List Nat) := index707.lookupStars (RankThreeLowData.stars 707) s

theorem tags707 : row707.agrees = true := by kernel_check_true

private theorem part707_0 : Segment (row707.fastSlot terminal707) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part707_4 : Segment (row707.fastSlot terminal707) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part707_8 : Segment (row707.fastSlot terminal707) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part707_12 : Segment (row707.fastSlot terminal707) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part707_16 : Segment (row707.fastSlot terminal707) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part707_20 : Segment (row707.fastSlot terminal707) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part707_24 : Segment (row707.fastSlot terminal707) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part707_28 : Segment (row707.fastSlot terminal707) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part707_32 : Segment (row707.fastSlot terminal707) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part707_36 : Segment (row707.fastSlot terminal707) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part707_40 : Segment (row707.fastSlot terminal707) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part707_44 : Segment (row707.fastSlot terminal707) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part707_48 : Segment (row707.fastSlot terminal707) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part707_52 : Segment (row707.fastSlot terminal707) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part707_56 : Segment (row707.fastSlot terminal707) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part707_60 : Segment (row707.fastSlot terminal707) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay707 : row707.run terminal707 = true :=
  row707.run_of_fast_segment (by decide) terminal707 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part707_0 part707_4) (combine part707_8 part707_12)) (combine (combine part707_16 part707_20) (combine part707_24 part707_28))) (combine (combine (combine part707_32 part707_36) (combine part707_40 part707_44)) (combine (combine part707_48 part707_52) (combine part707_56 part707_60))))

end Levine.RankThreeLowCharts
