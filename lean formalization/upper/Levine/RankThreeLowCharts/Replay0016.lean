import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data00
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal16 (_ : Nat) (s : List Nat) := index16.lookupStars (RankThreeLowData.stars 16) s

theorem tags16 : row16.agrees = true := by kernel_check_true

private theorem part16_0 : Segment (row16.fastSlot terminal16) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part16_4 : Segment (row16.fastSlot terminal16) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part16_8 : Segment (row16.fastSlot terminal16) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part16_12 : Segment (row16.fastSlot terminal16) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part16_16 : Segment (row16.fastSlot terminal16) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part16_20 : Segment (row16.fastSlot terminal16) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part16_24 : Segment (row16.fastSlot terminal16) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part16_28 : Segment (row16.fastSlot terminal16) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part16_32 : Segment (row16.fastSlot terminal16) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part16_36 : Segment (row16.fastSlot terminal16) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part16_40 : Segment (row16.fastSlot terminal16) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part16_44 : Segment (row16.fastSlot terminal16) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part16_48 : Segment (row16.fastSlot terminal16) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part16_52 : Segment (row16.fastSlot terminal16) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part16_56 : Segment (row16.fastSlot terminal16) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part16_60 : Segment (row16.fastSlot terminal16) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay16 : row16.run terminal16 = true :=
  row16.run_of_fast_segment (by decide) terminal16 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part16_0 part16_4) (combine part16_8 part16_12)) (combine (combine part16_16 part16_20) (combine part16_24 part16_28))) (combine (combine (combine part16_32 part16_36) (combine part16_40 part16_44)) (combine (combine part16_48 part16_52) (combine part16_56 part16_60))))

end Levine.RankThreeLowCharts
