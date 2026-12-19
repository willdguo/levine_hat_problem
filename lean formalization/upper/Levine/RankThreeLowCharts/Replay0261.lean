import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal261 (_ : Nat) (s : List Nat) := index261.lookupStars (RankThreeLowData.stars 261) s

theorem tags261 : row261.agrees = true := by kernel_check_true

private theorem part261_0 : Segment (row261.fastSlot terminal261) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part261_4 : Segment (row261.fastSlot terminal261) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part261_8 : Segment (row261.fastSlot terminal261) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part261_12 : Segment (row261.fastSlot terminal261) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part261_16 : Segment (row261.fastSlot terminal261) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part261_20 : Segment (row261.fastSlot terminal261) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part261_24 : Segment (row261.fastSlot terminal261) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part261_28 : Segment (row261.fastSlot terminal261) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part261_32 : Segment (row261.fastSlot terminal261) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part261_36 : Segment (row261.fastSlot terminal261) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part261_40 : Segment (row261.fastSlot terminal261) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part261_44 : Segment (row261.fastSlot terminal261) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part261_48 : Segment (row261.fastSlot terminal261) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part261_52 : Segment (row261.fastSlot terminal261) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part261_56 : Segment (row261.fastSlot terminal261) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part261_60 : Segment (row261.fastSlot terminal261) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay261 : row261.run terminal261 = true :=
  row261.run_of_fast_segment (by decide) terminal261 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part261_0 part261_4) (combine part261_8 part261_12)) (combine (combine part261_16 part261_20) (combine part261_24 part261_28))) (combine (combine (combine part261_32 part261_36) (combine part261_40 part261_44)) (combine (combine part261_48 part261_52) (combine part261_56 part261_60))))

end Levine.RankThreeLowCharts
