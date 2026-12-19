import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal249 (_ : Nat) (s : List Nat) := index249.lookupStars (RankThreeLowData.stars 249) s

theorem tags249 : row249.agrees = true := by kernel_check_true

private theorem part249_0 : Segment (row249.fastSlot terminal249) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part249_4 : Segment (row249.fastSlot terminal249) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part249_8 : Segment (row249.fastSlot terminal249) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part249_12 : Segment (row249.fastSlot terminal249) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part249_16 : Segment (row249.fastSlot terminal249) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part249_20 : Segment (row249.fastSlot terminal249) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part249_24 : Segment (row249.fastSlot terminal249) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part249_28 : Segment (row249.fastSlot terminal249) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part249_32 : Segment (row249.fastSlot terminal249) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part249_36 : Segment (row249.fastSlot terminal249) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part249_40 : Segment (row249.fastSlot terminal249) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part249_44 : Segment (row249.fastSlot terminal249) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part249_48 : Segment (row249.fastSlot terminal249) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part249_52 : Segment (row249.fastSlot terminal249) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part249_56 : Segment (row249.fastSlot terminal249) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part249_60 : Segment (row249.fastSlot terminal249) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay249 : row249.run terminal249 = true :=
  row249.run_of_fast_segment (by decide) terminal249 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part249_0 part249_4) (combine part249_8 part249_12)) (combine (combine part249_16 part249_20) (combine part249_24 part249_28))) (combine (combine (combine part249_32 part249_36) (combine part249_40 part249_44)) (combine (combine part249_48 part249_52) (combine part249_56 part249_60))))

end Levine.RankThreeLowCharts
