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

def terminal516 (_ : Nat) (s : List Nat) := index516.lookupStars (RankThreeLowData.stars 516) s

theorem tags516 : row516.agrees = true := by kernel_check_true

private theorem part516_0 : Segment (row516.fastSlot terminal516) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part516_4 : Segment (row516.fastSlot terminal516) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part516_8 : Segment (row516.fastSlot terminal516) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part516_12 : Segment (row516.fastSlot terminal516) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part516_16 : Segment (row516.fastSlot terminal516) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part516_20 : Segment (row516.fastSlot terminal516) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part516_24 : Segment (row516.fastSlot terminal516) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part516_28 : Segment (row516.fastSlot terminal516) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part516_32 : Segment (row516.fastSlot terminal516) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part516_36 : Segment (row516.fastSlot terminal516) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part516_40 : Segment (row516.fastSlot terminal516) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part516_44 : Segment (row516.fastSlot terminal516) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part516_48 : Segment (row516.fastSlot terminal516) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part516_52 : Segment (row516.fastSlot terminal516) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part516_56 : Segment (row516.fastSlot terminal516) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part516_60 : Segment (row516.fastSlot terminal516) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay516 : row516.run terminal516 = true :=
  row516.run_of_fast_segment (by decide) terminal516 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part516_0 part516_4) (combine part516_8 part516_12)) (combine (combine part516_16 part516_20) (combine part516_24 part516_28))) (combine (combine (combine part516_32 part516_36) (combine part516_40 part516_44)) (combine (combine part516_48 part516_52) (combine part516_56 part516_60))))

end Levine.RankThreeLowCharts
