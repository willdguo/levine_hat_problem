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

def terminal495 (_ : Nat) (s : List Nat) := index495.lookupStars (RankThreeLowData.stars 495) s

theorem tags495 : row495.agrees = true := by kernel_check_true

private theorem part495_0 : Segment (row495.fastSlot terminal495) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part495_4 : Segment (row495.fastSlot terminal495) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part495_8 : Segment (row495.fastSlot terminal495) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part495_12 : Segment (row495.fastSlot terminal495) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part495_16 : Segment (row495.fastSlot terminal495) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part495_20 : Segment (row495.fastSlot terminal495) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part495_24 : Segment (row495.fastSlot terminal495) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part495_28 : Segment (row495.fastSlot terminal495) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part495_32 : Segment (row495.fastSlot terminal495) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part495_36 : Segment (row495.fastSlot terminal495) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part495_40 : Segment (row495.fastSlot terminal495) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part495_44 : Segment (row495.fastSlot terminal495) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part495_48 : Segment (row495.fastSlot terminal495) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part495_52 : Segment (row495.fastSlot terminal495) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part495_56 : Segment (row495.fastSlot terminal495) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part495_60 : Segment (row495.fastSlot terminal495) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay495 : row495.run terminal495 = true :=
  row495.run_of_fast_segment (by decide) terminal495 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part495_0 part495_4) (combine part495_8 part495_12)) (combine (combine part495_16 part495_20) (combine part495_24 part495_28))) (combine (combine (combine part495_32 part495_36) (combine part495_40 part495_44)) (combine (combine part495_48 part495_52) (combine part495_56 part495_60))))

end Levine.RankThreeLowCharts
