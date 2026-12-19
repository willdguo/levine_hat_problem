import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data12
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal189 (_ : Nat) (s : List Nat) := index189.lookupStars (RankThreeLowData.stars 189) s

theorem tags189 : row189.agrees = true := by kernel_check_true

private theorem part189_0 : Segment (row189.fastSlot terminal189) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part189_4 : Segment (row189.fastSlot terminal189) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part189_8 : Segment (row189.fastSlot terminal189) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part189_12 : Segment (row189.fastSlot terminal189) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part189_16 : Segment (row189.fastSlot terminal189) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part189_20 : Segment (row189.fastSlot terminal189) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part189_24 : Segment (row189.fastSlot terminal189) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part189_28 : Segment (row189.fastSlot terminal189) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part189_32 : Segment (row189.fastSlot terminal189) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part189_36 : Segment (row189.fastSlot terminal189) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part189_40 : Segment (row189.fastSlot terminal189) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part189_44 : Segment (row189.fastSlot terminal189) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part189_48 : Segment (row189.fastSlot terminal189) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part189_52 : Segment (row189.fastSlot terminal189) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part189_56 : Segment (row189.fastSlot terminal189) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part189_60 : Segment (row189.fastSlot terminal189) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay189 : row189.run terminal189 = true :=
  row189.run_of_fast_segment (by decide) terminal189 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part189_0 part189_4) (combine part189_8 part189_12)) (combine (combine part189_16 part189_20) (combine part189_24 part189_28))) (combine (combine (combine part189_32 part189_36) (combine part189_40 part189_44)) (combine (combine part189_48 part189_52) (combine part189_56 part189_60))))

end Levine.RankThreeLowCharts
