import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal24 (_ : Nat) (s : List Nat) := index24.lookupStars (RankThreeLowData.stars 24) s

theorem tags24 : row24.agrees = true := by kernel_check_true

private theorem part24_0 : Segment (row24.fastSlot terminal24) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part24_4 : Segment (row24.fastSlot terminal24) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part24_8 : Segment (row24.fastSlot terminal24) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part24_12 : Segment (row24.fastSlot terminal24) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part24_16 : Segment (row24.fastSlot terminal24) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part24_20 : Segment (row24.fastSlot terminal24) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part24_24 : Segment (row24.fastSlot terminal24) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part24_28 : Segment (row24.fastSlot terminal24) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part24_32 : Segment (row24.fastSlot terminal24) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part24_36 : Segment (row24.fastSlot terminal24) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part24_40 : Segment (row24.fastSlot terminal24) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part24_44 : Segment (row24.fastSlot terminal24) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part24_48 : Segment (row24.fastSlot terminal24) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part24_52 : Segment (row24.fastSlot terminal24) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part24_56 : Segment (row24.fastSlot terminal24) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part24_60 : Segment (row24.fastSlot terminal24) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay24 : row24.run terminal24 = true :=
  row24.run_of_fast_segment (by decide) terminal24 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part24_0 part24_4) (combine part24_8 part24_12)) (combine (combine part24_16 part24_20) (combine part24_24 part24_28))) (combine (combine (combine part24_32 part24_36) (combine part24_40 part24_44)) (combine (combine part24_48 part24_52) (combine part24_56 part24_60))))

end Levine.RankThreeLowCharts
