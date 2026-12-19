import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal669 (_ : Nat) (s : List Nat) := index669.lookupStars (RankThreeLowData.stars 669) s

theorem tags669 : row669.agrees = true := by kernel_check_true

private theorem part669_0 : Segment (row669.fastSlot terminal669) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part669_4 : Segment (row669.fastSlot terminal669) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part669_8 : Segment (row669.fastSlot terminal669) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part669_12 : Segment (row669.fastSlot terminal669) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part669_16 : Segment (row669.fastSlot terminal669) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part669_20 : Segment (row669.fastSlot terminal669) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part669_24 : Segment (row669.fastSlot terminal669) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part669_28 : Segment (row669.fastSlot terminal669) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part669_32 : Segment (row669.fastSlot terminal669) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part669_36 : Segment (row669.fastSlot terminal669) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part669_40 : Segment (row669.fastSlot terminal669) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part669_44 : Segment (row669.fastSlot terminal669) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part669_48 : Segment (row669.fastSlot terminal669) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part669_52 : Segment (row669.fastSlot terminal669) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part669_56 : Segment (row669.fastSlot terminal669) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part669_60 : Segment (row669.fastSlot terminal669) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay669 : row669.run terminal669 = true :=
  row669.run_of_fast_segment (by decide) terminal669 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part669_0 part669_4) (combine part669_8 part669_12)) (combine (combine part669_16 part669_20) (combine part669_24 part669_28))) (combine (combine (combine part669_32 part669_36) (combine part669_40 part669_44)) (combine (combine part669_48 part669_52) (combine part669_56 part669_60))))

end Levine.RankThreeLowCharts
