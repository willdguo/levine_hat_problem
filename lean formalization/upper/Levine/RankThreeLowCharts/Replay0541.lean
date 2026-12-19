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

def terminal541 (_ : Nat) (s : List Nat) := index541.lookupStars (RankThreeLowData.stars 541) s

theorem tags541 : row541.agrees = true := by kernel_check_true

private theorem part541_0 : Segment (row541.fastSlot terminal541) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part541_4 : Segment (row541.fastSlot terminal541) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part541_8 : Segment (row541.fastSlot terminal541) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part541_12 : Segment (row541.fastSlot terminal541) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part541_16 : Segment (row541.fastSlot terminal541) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part541_20 : Segment (row541.fastSlot terminal541) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part541_24 : Segment (row541.fastSlot terminal541) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part541_28 : Segment (row541.fastSlot terminal541) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part541_32 : Segment (row541.fastSlot terminal541) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part541_36 : Segment (row541.fastSlot terminal541) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part541_40 : Segment (row541.fastSlot terminal541) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part541_44 : Segment (row541.fastSlot terminal541) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part541_48 : Segment (row541.fastSlot terminal541) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part541_52 : Segment (row541.fastSlot terminal541) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part541_56 : Segment (row541.fastSlot terminal541) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part541_60 : Segment (row541.fastSlot terminal541) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay541 : row541.run terminal541 = true :=
  row541.run_of_fast_segment (by decide) terminal541 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part541_0 part541_4) (combine part541_8 part541_12)) (combine (combine part541_16 part541_20) (combine part541_24 part541_28))) (combine (combine (combine part541_32 part541_36) (combine part541_40 part541_44)) (combine (combine part541_48 part541_52) (combine part541_56 part541_60))))

end Levine.RankThreeLowCharts
