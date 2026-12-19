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

def terminal45 (_ : Nat) (s : List Nat) := index45.lookupStars (RankThreeLowData.stars 45) s

theorem tags45 : row45.agrees = true := by kernel_check_true

private theorem part45_0 : Segment (row45.fastSlot terminal45) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part45_4 : Segment (row45.fastSlot terminal45) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part45_8 : Segment (row45.fastSlot terminal45) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part45_12 : Segment (row45.fastSlot terminal45) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part45_16 : Segment (row45.fastSlot terminal45) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part45_20 : Segment (row45.fastSlot terminal45) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part45_24 : Segment (row45.fastSlot terminal45) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part45_28 : Segment (row45.fastSlot terminal45) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part45_32 : Segment (row45.fastSlot terminal45) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part45_36 : Segment (row45.fastSlot terminal45) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part45_40 : Segment (row45.fastSlot terminal45) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part45_44 : Segment (row45.fastSlot terminal45) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part45_48 : Segment (row45.fastSlot terminal45) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part45_52 : Segment (row45.fastSlot terminal45) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part45_56 : Segment (row45.fastSlot terminal45) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part45_60 : Segment (row45.fastSlot terminal45) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay45 : row45.run terminal45 = true :=
  row45.run_of_fast_segment (by decide) terminal45 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part45_0 part45_4) (combine part45_8 part45_12)) (combine (combine part45_16 part45_20) (combine part45_24 part45_28))) (combine (combine (combine part45_32 part45_36) (combine part45_40 part45_44)) (combine (combine part45_48 part45_52) (combine part45_56 part45_60))))

end Levine.RankThreeLowCharts
