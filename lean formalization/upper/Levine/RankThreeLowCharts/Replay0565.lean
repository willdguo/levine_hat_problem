import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal565 (_ : Nat) (s : List Nat) := index565.lookupStars (RankThreeLowData.stars 565) s

theorem tags565 : row565.agrees = true := by kernel_check_true

private theorem part565_0 : Segment (row565.fastSlot terminal565) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part565_4 : Segment (row565.fastSlot terminal565) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part565_8 : Segment (row565.fastSlot terminal565) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part565_12 : Segment (row565.fastSlot terminal565) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part565_16 : Segment (row565.fastSlot terminal565) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part565_20 : Segment (row565.fastSlot terminal565) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part565_24 : Segment (row565.fastSlot terminal565) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part565_28 : Segment (row565.fastSlot terminal565) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part565_32 : Segment (row565.fastSlot terminal565) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part565_36 : Segment (row565.fastSlot terminal565) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part565_40 : Segment (row565.fastSlot terminal565) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part565_44 : Segment (row565.fastSlot terminal565) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part565_48 : Segment (row565.fastSlot terminal565) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part565_52 : Segment (row565.fastSlot terminal565) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part565_56 : Segment (row565.fastSlot terminal565) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part565_60 : Segment (row565.fastSlot terminal565) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay565 : row565.run terminal565 = true :=
  row565.run_of_fast_segment (by decide) terminal565 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part565_0 part565_4) (combine part565_8 part565_12)) (combine (combine part565_16 part565_20) (combine part565_24 part565_28))) (combine (combine (combine part565_32 part565_36) (combine part565_40 part565_44)) (combine (combine part565_48 part565_52) (combine part565_56 part565_60))))

end Levine.RankThreeLowCharts
