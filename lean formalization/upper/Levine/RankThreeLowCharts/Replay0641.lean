import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal641 (_ : Nat) (s : List Nat) := index641.lookupStars (RankThreeLowData.stars 641) s

theorem tags641 : row641.agrees = true := by kernel_check_true

private theorem part641_0 : Segment (row641.fastSlot terminal641) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part641_4 : Segment (row641.fastSlot terminal641) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part641_8 : Segment (row641.fastSlot terminal641) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part641_12 : Segment (row641.fastSlot terminal641) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part641_16 : Segment (row641.fastSlot terminal641) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part641_20 : Segment (row641.fastSlot terminal641) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part641_24 : Segment (row641.fastSlot terminal641) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part641_28 : Segment (row641.fastSlot terminal641) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part641_32 : Segment (row641.fastSlot terminal641) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part641_36 : Segment (row641.fastSlot terminal641) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part641_40 : Segment (row641.fastSlot terminal641) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part641_44 : Segment (row641.fastSlot terminal641) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part641_48 : Segment (row641.fastSlot terminal641) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part641_52 : Segment (row641.fastSlot terminal641) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part641_56 : Segment (row641.fastSlot terminal641) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part641_60 : Segment (row641.fastSlot terminal641) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay641 : row641.run terminal641 = true :=
  row641.run_of_fast_segment (by decide) terminal641 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part641_0 part641_4) (combine part641_8 part641_12)) (combine (combine part641_16 part641_20) (combine part641_24 part641_28))) (combine (combine (combine part641_32 part641_36) (combine part641_40 part641_44)) (combine (combine part641_48 part641_52) (combine part641_56 part641_60))))

end Levine.RankThreeLowCharts
