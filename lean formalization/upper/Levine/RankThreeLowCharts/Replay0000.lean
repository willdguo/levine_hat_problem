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

def terminal0 (_ : Nat) (s : List Nat) := index0.lookupStars (RankThreeLowData.stars 0) s

theorem tags0 : row0.agrees = true := by kernel_check_true

private theorem part0_0 : Segment (row0.fastSlot terminal0) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part0_4 : Segment (row0.fastSlot terminal0) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part0_8 : Segment (row0.fastSlot terminal0) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part0_12 : Segment (row0.fastSlot terminal0) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part0_16 : Segment (row0.fastSlot terminal0) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part0_20 : Segment (row0.fastSlot terminal0) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part0_24 : Segment (row0.fastSlot terminal0) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part0_28 : Segment (row0.fastSlot terminal0) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part0_32 : Segment (row0.fastSlot terminal0) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part0_36 : Segment (row0.fastSlot terminal0) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part0_40 : Segment (row0.fastSlot terminal0) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part0_44 : Segment (row0.fastSlot terminal0) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part0_48 : Segment (row0.fastSlot terminal0) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part0_52 : Segment (row0.fastSlot terminal0) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part0_56 : Segment (row0.fastSlot terminal0) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part0_60 : Segment (row0.fastSlot terminal0) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay0 : row0.run terminal0 = true :=
  row0.run_of_fast_segment (by decide) terminal0 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part0_0 part0_4) (combine part0_8 part0_12)) (combine (combine part0_16 part0_20) (combine part0_24 part0_28))) (combine (combine (combine part0_32 part0_36) (combine part0_40 part0_44)) (combine (combine part0_48 part0_52) (combine part0_56 part0_60))))

end Levine.RankThreeLowCharts
