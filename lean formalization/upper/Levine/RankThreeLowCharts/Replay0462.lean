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

def terminal462 (_ : Nat) (s : List Nat) := index462.lookupStars (RankThreeLowData.stars 462) s

theorem tags462 : row462.agrees = true := by kernel_check_true

private theorem part462_0 : Segment (row462.fastSlot terminal462) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part462_4 : Segment (row462.fastSlot terminal462) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part462_8 : Segment (row462.fastSlot terminal462) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part462_12 : Segment (row462.fastSlot terminal462) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part462_16 : Segment (row462.fastSlot terminal462) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part462_20 : Segment (row462.fastSlot terminal462) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part462_24 : Segment (row462.fastSlot terminal462) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part462_28 : Segment (row462.fastSlot terminal462) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part462_32 : Segment (row462.fastSlot terminal462) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part462_36 : Segment (row462.fastSlot terminal462) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part462_40 : Segment (row462.fastSlot terminal462) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part462_44 : Segment (row462.fastSlot terminal462) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part462_48 : Segment (row462.fastSlot terminal462) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part462_52 : Segment (row462.fastSlot terminal462) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part462_56 : Segment (row462.fastSlot terminal462) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part462_60 : Segment (row462.fastSlot terminal462) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay462 : row462.run terminal462 = true :=
  row462.run_of_fast_segment (by decide) terminal462 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part462_0 part462_4) (combine part462_8 part462_12)) (combine (combine part462_16 part462_20) (combine part462_24 part462_28))) (combine (combine (combine part462_32 part462_36) (combine part462_40 part462_44)) (combine (combine part462_48 part462_52) (combine part462_56 part462_60))))

end Levine.RankThreeLowCharts
