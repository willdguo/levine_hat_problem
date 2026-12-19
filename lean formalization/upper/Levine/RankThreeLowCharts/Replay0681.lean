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

def terminal681 (_ : Nat) (s : List Nat) := index681.lookupStars (RankThreeLowData.stars 681) s

theorem tags681 : row681.agrees = true := by kernel_check_true

private theorem part681_0 : Segment (row681.fastSlot terminal681) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part681_4 : Segment (row681.fastSlot terminal681) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part681_8 : Segment (row681.fastSlot terminal681) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part681_12 : Segment (row681.fastSlot terminal681) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part681_16 : Segment (row681.fastSlot terminal681) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part681_20 : Segment (row681.fastSlot terminal681) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part681_24 : Segment (row681.fastSlot terminal681) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part681_28 : Segment (row681.fastSlot terminal681) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part681_32 : Segment (row681.fastSlot terminal681) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part681_36 : Segment (row681.fastSlot terminal681) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part681_40 : Segment (row681.fastSlot terminal681) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part681_44 : Segment (row681.fastSlot terminal681) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part681_48 : Segment (row681.fastSlot terminal681) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part681_52 : Segment (row681.fastSlot terminal681) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part681_56 : Segment (row681.fastSlot terminal681) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part681_60 : Segment (row681.fastSlot terminal681) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay681 : row681.run terminal681 = true :=
  row681.run_of_fast_segment (by decide) terminal681 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part681_0 part681_4) (combine part681_8 part681_12)) (combine (combine part681_16 part681_20) (combine part681_24 part681_28))) (combine (combine (combine part681_32 part681_36) (combine part681_40 part681_44)) (combine (combine part681_48 part681_52) (combine part681_56 part681_60))))

end Levine.RankThreeLowCharts
