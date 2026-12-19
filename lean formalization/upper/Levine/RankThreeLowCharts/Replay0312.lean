import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal312 (_ : Nat) (s : List Nat) := index312.lookupStars (RankThreeLowData.stars 312) s

theorem tags312 : row312.agrees = true := by kernel_check_true

private theorem part312_0 : Segment (row312.fastSlot terminal312) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part312_4 : Segment (row312.fastSlot terminal312) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part312_8 : Segment (row312.fastSlot terminal312) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part312_12 : Segment (row312.fastSlot terminal312) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part312_16 : Segment (row312.fastSlot terminal312) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part312_20 : Segment (row312.fastSlot terminal312) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part312_24 : Segment (row312.fastSlot terminal312) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part312_28 : Segment (row312.fastSlot terminal312) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part312_32 : Segment (row312.fastSlot terminal312) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part312_36 : Segment (row312.fastSlot terminal312) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part312_40 : Segment (row312.fastSlot terminal312) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part312_44 : Segment (row312.fastSlot terminal312) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part312_48 : Segment (row312.fastSlot terminal312) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part312_52 : Segment (row312.fastSlot terminal312) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part312_56 : Segment (row312.fastSlot terminal312) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part312_60 : Segment (row312.fastSlot terminal312) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay312 : row312.run terminal312 = true :=
  row312.run_of_fast_segment (by decide) terminal312 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part312_0 part312_4) (combine part312_8 part312_12)) (combine (combine part312_16 part312_20) (combine part312_24 part312_28))) (combine (combine (combine part312_32 part312_36) (combine part312_40 part312_44)) (combine (combine part312_48 part312_52) (combine part312_56 part312_60))))

end Levine.RankThreeLowCharts
