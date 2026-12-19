import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal296 (_ : Nat) (s : List Nat) := index296.lookupStars (RankThreeLowData.stars 296) s

theorem tags296 : row296.agrees = true := by kernel_check_true

private theorem part296_0 : Segment (row296.fastSlot terminal296) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part296_4 : Segment (row296.fastSlot terminal296) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part296_8 : Segment (row296.fastSlot terminal296) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part296_12 : Segment (row296.fastSlot terminal296) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part296_16 : Segment (row296.fastSlot terminal296) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part296_20 : Segment (row296.fastSlot terminal296) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part296_24 : Segment (row296.fastSlot terminal296) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part296_28 : Segment (row296.fastSlot terminal296) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part296_32 : Segment (row296.fastSlot terminal296) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part296_36 : Segment (row296.fastSlot terminal296) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part296_40 : Segment (row296.fastSlot terminal296) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part296_44 : Segment (row296.fastSlot terminal296) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part296_48 : Segment (row296.fastSlot terminal296) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part296_52 : Segment (row296.fastSlot terminal296) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part296_56 : Segment (row296.fastSlot terminal296) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part296_60 : Segment (row296.fastSlot terminal296) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay296 : row296.run terminal296 = true :=
  row296.run_of_fast_segment (by decide) terminal296 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part296_0 part296_4) (combine part296_8 part296_12)) (combine (combine part296_16 part296_20) (combine part296_24 part296_28))) (combine (combine (combine part296_32 part296_36) (combine part296_40 part296_44)) (combine (combine part296_48 part296_52) (combine part296_56 part296_60))))

end Levine.RankThreeLowCharts
