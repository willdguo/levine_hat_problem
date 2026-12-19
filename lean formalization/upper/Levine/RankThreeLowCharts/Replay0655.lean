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

def terminal655 (_ : Nat) (s : List Nat) := index655.lookupStars (RankThreeLowData.stars 655) s

theorem tags655 : row655.agrees = true := by kernel_check_true

private theorem part655_0 : Segment (row655.fastSlot terminal655) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part655_4 : Segment (row655.fastSlot terminal655) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part655_8 : Segment (row655.fastSlot terminal655) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part655_12 : Segment (row655.fastSlot terminal655) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part655_16 : Segment (row655.fastSlot terminal655) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part655_20 : Segment (row655.fastSlot terminal655) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part655_24 : Segment (row655.fastSlot terminal655) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part655_28 : Segment (row655.fastSlot terminal655) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part655_32 : Segment (row655.fastSlot terminal655) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part655_36 : Segment (row655.fastSlot terminal655) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part655_40 : Segment (row655.fastSlot terminal655) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part655_44 : Segment (row655.fastSlot terminal655) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part655_48 : Segment (row655.fastSlot terminal655) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part655_52 : Segment (row655.fastSlot terminal655) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part655_56 : Segment (row655.fastSlot terminal655) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part655_60 : Segment (row655.fastSlot terminal655) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay655 : row655.run terminal655 = true :=
  row655.run_of_fast_segment (by decide) terminal655 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part655_0 part655_4) (combine part655_8 part655_12)) (combine (combine part655_16 part655_20) (combine part655_24 part655_28))) (combine (combine (combine part655_32 part655_36) (combine part655_40 part655_44)) (combine (combine part655_48 part655_52) (combine part655_56 part655_60))))

end Levine.RankThreeLowCharts
