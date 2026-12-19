import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal560 (_ : Nat) (s : List Nat) := index560.lookupStars (RankThreeLowData.stars 560) s

theorem tags560 : row560.agrees = true := by kernel_check_true

private theorem part560_0 : Segment (row560.fastSlot terminal560) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part560_4 : Segment (row560.fastSlot terminal560) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part560_8 : Segment (row560.fastSlot terminal560) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part560_12 : Segment (row560.fastSlot terminal560) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part560_16 : Segment (row560.fastSlot terminal560) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part560_20 : Segment (row560.fastSlot terminal560) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part560_24 : Segment (row560.fastSlot terminal560) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part560_28 : Segment (row560.fastSlot terminal560) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part560_32 : Segment (row560.fastSlot terminal560) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part560_36 : Segment (row560.fastSlot terminal560) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part560_40 : Segment (row560.fastSlot terminal560) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part560_44 : Segment (row560.fastSlot terminal560) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part560_48 : Segment (row560.fastSlot terminal560) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part560_52 : Segment (row560.fastSlot terminal560) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part560_56 : Segment (row560.fastSlot terminal560) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part560_60 : Segment (row560.fastSlot terminal560) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay560 : row560.run terminal560 = true :=
  row560.run_of_fast_segment (by decide) terminal560 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part560_0 part560_4) (combine part560_8 part560_12)) (combine (combine part560_16 part560_20) (combine part560_24 part560_28))) (combine (combine (combine part560_32 part560_36) (combine part560_40 part560_44)) (combine (combine part560_48 part560_52) (combine part560_56 part560_60))))

end Levine.RankThreeLowCharts
