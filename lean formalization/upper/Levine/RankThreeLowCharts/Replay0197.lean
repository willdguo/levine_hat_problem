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

def terminal197 (_ : Nat) (s : List Nat) := index197.lookupStars (RankThreeLowData.stars 197) s

theorem tags197 : row197.agrees = true := by kernel_check_true

private theorem part197_0 : Segment (row197.fastSlot terminal197) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part197_4 : Segment (row197.fastSlot terminal197) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part197_8 : Segment (row197.fastSlot terminal197) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part197_12 : Segment (row197.fastSlot terminal197) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part197_16 : Segment (row197.fastSlot terminal197) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part197_20 : Segment (row197.fastSlot terminal197) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part197_24 : Segment (row197.fastSlot terminal197) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part197_28 : Segment (row197.fastSlot terminal197) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part197_32 : Segment (row197.fastSlot terminal197) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part197_36 : Segment (row197.fastSlot terminal197) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part197_40 : Segment (row197.fastSlot terminal197) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part197_44 : Segment (row197.fastSlot terminal197) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part197_48 : Segment (row197.fastSlot terminal197) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part197_52 : Segment (row197.fastSlot terminal197) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part197_56 : Segment (row197.fastSlot terminal197) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part197_60 : Segment (row197.fastSlot terminal197) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay197 : row197.run terminal197 = true :=
  row197.run_of_fast_segment (by decide) terminal197 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part197_0 part197_4) (combine part197_8 part197_12)) (combine (combine part197_16 part197_20) (combine part197_24 part197_28))) (combine (combine (combine part197_32 part197_36) (combine part197_40 part197_44)) (combine (combine part197_48 part197_52) (combine part197_56 part197_60))))

end Levine.RankThreeLowCharts
