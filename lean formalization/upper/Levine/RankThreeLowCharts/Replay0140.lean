import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal140 (_ : Nat) (s : List Nat) := index140.lookupStars (RankThreeLowData.stars 140) s

theorem tags140 : row140.agrees = true := by kernel_check_true

private theorem part140_0 : Segment (row140.fastSlot terminal140) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part140_4 : Segment (row140.fastSlot terminal140) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part140_8 : Segment (row140.fastSlot terminal140) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part140_12 : Segment (row140.fastSlot terminal140) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part140_16 : Segment (row140.fastSlot terminal140) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part140_20 : Segment (row140.fastSlot terminal140) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part140_24 : Segment (row140.fastSlot terminal140) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part140_28 : Segment (row140.fastSlot terminal140) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part140_32 : Segment (row140.fastSlot terminal140) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part140_36 : Segment (row140.fastSlot terminal140) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part140_40 : Segment (row140.fastSlot terminal140) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part140_44 : Segment (row140.fastSlot terminal140) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part140_48 : Segment (row140.fastSlot terminal140) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part140_52 : Segment (row140.fastSlot terminal140) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part140_56 : Segment (row140.fastSlot terminal140) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part140_60 : Segment (row140.fastSlot terminal140) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay140 : row140.run terminal140 = true :=
  row140.run_of_fast_segment (by decide) terminal140 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part140_0 part140_4) (combine part140_8 part140_12)) (combine (combine part140_16 part140_20) (combine part140_24 part140_28))) (combine (combine (combine part140_32 part140_36) (combine part140_40 part140_44)) (combine (combine part140_48 part140_52) (combine part140_56 part140_60))))

end Levine.RankThreeLowCharts
