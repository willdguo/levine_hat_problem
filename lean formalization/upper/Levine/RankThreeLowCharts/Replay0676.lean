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

def terminal676 (_ : Nat) (s : List Nat) := index676.lookupStars (RankThreeLowData.stars 676) s

theorem tags676 : row676.agrees = true := by kernel_check_true

private theorem part676_0 : Segment (row676.fastSlot terminal676) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part676_4 : Segment (row676.fastSlot terminal676) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part676_8 : Segment (row676.fastSlot terminal676) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part676_12 : Segment (row676.fastSlot terminal676) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part676_16 : Segment (row676.fastSlot terminal676) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part676_20 : Segment (row676.fastSlot terminal676) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part676_24 : Segment (row676.fastSlot terminal676) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part676_28 : Segment (row676.fastSlot terminal676) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part676_32 : Segment (row676.fastSlot terminal676) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part676_36 : Segment (row676.fastSlot terminal676) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part676_40 : Segment (row676.fastSlot terminal676) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part676_44 : Segment (row676.fastSlot terminal676) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part676_48 : Segment (row676.fastSlot terminal676) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part676_52 : Segment (row676.fastSlot terminal676) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part676_56 : Segment (row676.fastSlot terminal676) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part676_60 : Segment (row676.fastSlot terminal676) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay676 : row676.run terminal676 = true :=
  row676.run_of_fast_segment (by decide) terminal676 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part676_0 part676_4) (combine part676_8 part676_12)) (combine (combine part676_16 part676_20) (combine part676_24 part676_28))) (combine (combine (combine part676_32 part676_36) (combine part676_40 part676_44)) (combine (combine part676_48 part676_52) (combine part676_56 part676_60))))

end Levine.RankThreeLowCharts
