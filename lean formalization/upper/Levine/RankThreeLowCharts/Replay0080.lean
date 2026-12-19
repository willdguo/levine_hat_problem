import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal80 (_ : Nat) (s : List Nat) := index80.lookupStars (RankThreeLowData.stars 80) s

theorem tags80 : row80.agrees = true := by kernel_check_true

private theorem part80_0 : Segment (row80.fastSlot terminal80) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part80_4 : Segment (row80.fastSlot terminal80) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part80_8 : Segment (row80.fastSlot terminal80) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part80_12 : Segment (row80.fastSlot terminal80) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part80_16 : Segment (row80.fastSlot terminal80) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part80_20 : Segment (row80.fastSlot terminal80) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part80_24 : Segment (row80.fastSlot terminal80) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part80_28 : Segment (row80.fastSlot terminal80) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part80_32 : Segment (row80.fastSlot terminal80) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part80_36 : Segment (row80.fastSlot terminal80) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part80_40 : Segment (row80.fastSlot terminal80) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part80_44 : Segment (row80.fastSlot terminal80) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part80_48 : Segment (row80.fastSlot terminal80) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part80_52 : Segment (row80.fastSlot terminal80) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part80_56 : Segment (row80.fastSlot terminal80) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part80_60 : Segment (row80.fastSlot terminal80) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay80 : row80.run terminal80 = true :=
  row80.run_of_fast_segment (by decide) terminal80 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part80_0 part80_4) (combine part80_8 part80_12)) (combine (combine part80_16 part80_20) (combine part80_24 part80_28))) (combine (combine (combine part80_32 part80_36) (combine part80_40 part80_44)) (combine (combine part80_48 part80_52) (combine part80_56 part80_60))))

end Levine.RankThreeLowCharts
