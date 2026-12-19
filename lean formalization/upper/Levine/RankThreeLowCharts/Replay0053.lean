import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal53 (_ : Nat) (s : List Nat) := index53.lookupStars (RankThreeLowData.stars 53) s

theorem tags53 : row53.agrees = true := by kernel_check_true

private theorem part53_0 : Segment (row53.fastSlot terminal53) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part53_4 : Segment (row53.fastSlot terminal53) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part53_8 : Segment (row53.fastSlot terminal53) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part53_12 : Segment (row53.fastSlot terminal53) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part53_16 : Segment (row53.fastSlot terminal53) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part53_20 : Segment (row53.fastSlot terminal53) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part53_24 : Segment (row53.fastSlot terminal53) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part53_28 : Segment (row53.fastSlot terminal53) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part53_32 : Segment (row53.fastSlot terminal53) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part53_36 : Segment (row53.fastSlot terminal53) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part53_40 : Segment (row53.fastSlot terminal53) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part53_44 : Segment (row53.fastSlot terminal53) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part53_48 : Segment (row53.fastSlot terminal53) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part53_52 : Segment (row53.fastSlot terminal53) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part53_56 : Segment (row53.fastSlot terminal53) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part53_60 : Segment (row53.fastSlot terminal53) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay53 : row53.run terminal53 = true :=
  row53.run_of_fast_segment (by decide) terminal53 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part53_0 part53_4) (combine part53_8 part53_12)) (combine (combine part53_16 part53_20) (combine part53_24 part53_28))) (combine (combine (combine part53_32 part53_36) (combine part53_40 part53_44)) (combine (combine part53_48 part53_52) (combine part53_56 part53_60))))

end Levine.RankThreeLowCharts
