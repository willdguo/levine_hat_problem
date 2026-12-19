import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal500 (_ : Nat) (s : List Nat) := index500.lookupStars (RankThreeLowData.stars 500) s

theorem tags500 : row500.agrees = true := by kernel_check_true

private theorem part500_0 : Segment (row500.fastSlot terminal500) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part500_4 : Segment (row500.fastSlot terminal500) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part500_8 : Segment (row500.fastSlot terminal500) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part500_12 : Segment (row500.fastSlot terminal500) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part500_16 : Segment (row500.fastSlot terminal500) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part500_20 : Segment (row500.fastSlot terminal500) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part500_24 : Segment (row500.fastSlot terminal500) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part500_28 : Segment (row500.fastSlot terminal500) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part500_32 : Segment (row500.fastSlot terminal500) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part500_36 : Segment (row500.fastSlot terminal500) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part500_40 : Segment (row500.fastSlot terminal500) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part500_44 : Segment (row500.fastSlot terminal500) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part500_48 : Segment (row500.fastSlot terminal500) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part500_52 : Segment (row500.fastSlot terminal500) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part500_56 : Segment (row500.fastSlot terminal500) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part500_60 : Segment (row500.fastSlot terminal500) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay500 : row500.run terminal500 = true :=
  row500.run_of_fast_segment (by decide) terminal500 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part500_0 part500_4) (combine part500_8 part500_12)) (combine (combine part500_16 part500_20) (combine part500_24 part500_28))) (combine (combine (combine part500_32 part500_36) (combine part500_40 part500_44)) (combine (combine part500_48 part500_52) (combine part500_56 part500_60))))

end Levine.RankThreeLowCharts
