import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal467 (_ : Nat) (s : List Nat) := index467.lookupStars (RankThreeLowData.stars 467) s

theorem tags467 : row467.agrees = true := by kernel_check_true

private theorem part467_0 : Segment (row467.fastSlot terminal467) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part467_4 : Segment (row467.fastSlot terminal467) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part467_8 : Segment (row467.fastSlot terminal467) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part467_12 : Segment (row467.fastSlot terminal467) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part467_16 : Segment (row467.fastSlot terminal467) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part467_20 : Segment (row467.fastSlot terminal467) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part467_24 : Segment (row467.fastSlot terminal467) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part467_28 : Segment (row467.fastSlot terminal467) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part467_32 : Segment (row467.fastSlot terminal467) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part467_36 : Segment (row467.fastSlot terminal467) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part467_40 : Segment (row467.fastSlot terminal467) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part467_44 : Segment (row467.fastSlot terminal467) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part467_48 : Segment (row467.fastSlot terminal467) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part467_52 : Segment (row467.fastSlot terminal467) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part467_56 : Segment (row467.fastSlot terminal467) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part467_60 : Segment (row467.fastSlot terminal467) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay467 : row467.run terminal467 = true :=
  row467.run_of_fast_segment (by decide) terminal467 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part467_0 part467_4) (combine part467_8 part467_12)) (combine (combine part467_16 part467_20) (combine part467_24 part467_28))) (combine (combine (combine part467_32 part467_36) (combine part467_40 part467_44)) (combine (combine part467_48 part467_52) (combine part467_56 part467_60))))

end Levine.RankThreeLowCharts
