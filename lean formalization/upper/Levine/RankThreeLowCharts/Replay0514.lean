import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal514 (_ : Nat) (s : List Nat) := index514.lookupStars (RankThreeLowData.stars 514) s

theorem tags514 : row514.agrees = true := by kernel_check_true

private theorem part514_0 : Segment (row514.fastSlot terminal514) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part514_4 : Segment (row514.fastSlot terminal514) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part514_8 : Segment (row514.fastSlot terminal514) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part514_12 : Segment (row514.fastSlot terminal514) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part514_16 : Segment (row514.fastSlot terminal514) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part514_20 : Segment (row514.fastSlot terminal514) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part514_24 : Segment (row514.fastSlot terminal514) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part514_28 : Segment (row514.fastSlot terminal514) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part514_32 : Segment (row514.fastSlot terminal514) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part514_36 : Segment (row514.fastSlot terminal514) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part514_40 : Segment (row514.fastSlot terminal514) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part514_44 : Segment (row514.fastSlot terminal514) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part514_48 : Segment (row514.fastSlot terminal514) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part514_52 : Segment (row514.fastSlot terminal514) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part514_56 : Segment (row514.fastSlot terminal514) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part514_60 : Segment (row514.fastSlot terminal514) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay514 : row514.run terminal514 = true :=
  row514.run_of_fast_segment (by decide) terminal514 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part514_0 part514_4) (combine part514_8 part514_12)) (combine (combine part514_16 part514_20) (combine part514_24 part514_28))) (combine (combine (combine part514_32 part514_36) (combine part514_40 part514_44)) (combine (combine part514_48 part514_52) (combine part514_56 part514_60))))

end Levine.RankThreeLowCharts
