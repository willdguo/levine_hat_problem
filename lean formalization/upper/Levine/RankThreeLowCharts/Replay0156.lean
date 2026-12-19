import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal156 (_ : Nat) (s : List Nat) := index156.lookupStars (RankThreeLowData.stars 156) s

theorem tags156 : row156.agrees = true := by kernel_check_true

private theorem part156_0 : Segment (row156.fastSlot terminal156) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part156_4 : Segment (row156.fastSlot terminal156) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part156_8 : Segment (row156.fastSlot terminal156) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part156_12 : Segment (row156.fastSlot terminal156) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part156_16 : Segment (row156.fastSlot terminal156) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part156_20 : Segment (row156.fastSlot terminal156) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part156_24 : Segment (row156.fastSlot terminal156) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part156_28 : Segment (row156.fastSlot terminal156) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part156_32 : Segment (row156.fastSlot terminal156) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part156_36 : Segment (row156.fastSlot terminal156) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part156_40 : Segment (row156.fastSlot terminal156) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part156_44 : Segment (row156.fastSlot terminal156) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part156_48 : Segment (row156.fastSlot terminal156) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part156_52 : Segment (row156.fastSlot terminal156) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part156_56 : Segment (row156.fastSlot terminal156) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part156_60 : Segment (row156.fastSlot terminal156) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay156 : row156.run terminal156 = true :=
  row156.run_of_fast_segment (by decide) terminal156 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part156_0 part156_4) (combine part156_8 part156_12)) (combine (combine part156_16 part156_20) (combine part156_24 part156_28))) (combine (combine (combine part156_32 part156_36) (combine part156_40 part156_44)) (combine (combine part156_48 part156_52) (combine part156_56 part156_60))))

end Levine.RankThreeLowCharts
