import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal265 (_ : Nat) (s : List Nat) := index265.lookupStars (RankThreeLowData.stars 265) s

theorem tags265 : row265.agrees = true := by kernel_check_true

private theorem part265_0 : Segment (row265.fastSlot terminal265) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part265_4 : Segment (row265.fastSlot terminal265) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part265_8 : Segment (row265.fastSlot terminal265) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part265_12 : Segment (row265.fastSlot terminal265) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part265_16 : Segment (row265.fastSlot terminal265) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part265_20 : Segment (row265.fastSlot terminal265) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part265_24 : Segment (row265.fastSlot terminal265) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part265_28 : Segment (row265.fastSlot terminal265) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part265_32 : Segment (row265.fastSlot terminal265) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part265_36 : Segment (row265.fastSlot terminal265) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part265_40 : Segment (row265.fastSlot terminal265) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part265_44 : Segment (row265.fastSlot terminal265) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part265_48 : Segment (row265.fastSlot terminal265) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part265_52 : Segment (row265.fastSlot terminal265) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part265_56 : Segment (row265.fastSlot terminal265) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part265_60 : Segment (row265.fastSlot terminal265) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay265 : row265.run terminal265 = true :=
  row265.run_of_fast_segment (by decide) terminal265 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part265_0 part265_4) (combine part265_8 part265_12)) (combine (combine part265_16 part265_20) (combine part265_24 part265_28))) (combine (combine (combine part265_32 part265_36) (combine part265_40 part265_44)) (combine (combine part265_48 part265_52) (combine part265_56 part265_60))))

end Levine.RankThreeLowCharts
