import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal557 (_ : Nat) (s : List Nat) := index557.lookupStars (RankThreeLowData.stars 557) s

theorem tags557 : row557.agrees = true := by kernel_check_true

private theorem part557_0 : Segment (row557.fastSlot terminal557) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part557_4 : Segment (row557.fastSlot terminal557) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part557_8 : Segment (row557.fastSlot terminal557) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part557_12 : Segment (row557.fastSlot terminal557) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part557_16 : Segment (row557.fastSlot terminal557) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part557_20 : Segment (row557.fastSlot terminal557) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part557_24 : Segment (row557.fastSlot terminal557) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part557_28 : Segment (row557.fastSlot terminal557) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part557_32 : Segment (row557.fastSlot terminal557) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part557_36 : Segment (row557.fastSlot terminal557) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part557_40 : Segment (row557.fastSlot terminal557) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part557_44 : Segment (row557.fastSlot terminal557) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part557_48 : Segment (row557.fastSlot terminal557) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part557_52 : Segment (row557.fastSlot terminal557) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part557_56 : Segment (row557.fastSlot terminal557) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part557_60 : Segment (row557.fastSlot terminal557) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay557 : row557.run terminal557 = true :=
  row557.run_of_fast_segment (by decide) terminal557 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part557_0 part557_4) (combine part557_8 part557_12)) (combine (combine part557_16 part557_20) (combine part557_24 part557_28))) (combine (combine (combine part557_32 part557_36) (combine part557_40 part557_44)) (combine (combine part557_48 part557_52) (combine part557_56 part557_60))))

end Levine.RankThreeLowCharts
