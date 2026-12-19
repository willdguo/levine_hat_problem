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

def terminal267 (_ : Nat) (s : List Nat) := index267.lookupStars (RankThreeLowData.stars 267) s

theorem tags267 : row267.agrees = true := by kernel_check_true

private theorem part267_0 : Segment (row267.fastSlot terminal267) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part267_4 : Segment (row267.fastSlot terminal267) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part267_8 : Segment (row267.fastSlot terminal267) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part267_12 : Segment (row267.fastSlot terminal267) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part267_16 : Segment (row267.fastSlot terminal267) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part267_20 : Segment (row267.fastSlot terminal267) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part267_24 : Segment (row267.fastSlot terminal267) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part267_28 : Segment (row267.fastSlot terminal267) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part267_32 : Segment (row267.fastSlot terminal267) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part267_36 : Segment (row267.fastSlot terminal267) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part267_40 : Segment (row267.fastSlot terminal267) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part267_44 : Segment (row267.fastSlot terminal267) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part267_48 : Segment (row267.fastSlot terminal267) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part267_52 : Segment (row267.fastSlot terminal267) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part267_56 : Segment (row267.fastSlot terminal267) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part267_60 : Segment (row267.fastSlot terminal267) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay267 : row267.run terminal267 = true :=
  row267.run_of_fast_segment (by decide) terminal267 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part267_0 part267_4) (combine part267_8 part267_12)) (combine (combine part267_16 part267_20) (combine part267_24 part267_28))) (combine (combine (combine part267_32 part267_36) (combine part267_40 part267_44)) (combine (combine part267_48 part267_52) (combine part267_56 part267_60))))

end Levine.RankThreeLowCharts
