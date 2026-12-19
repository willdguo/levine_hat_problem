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

def terminal456 (_ : Nat) (s : List Nat) := index456.lookupStars (RankThreeLowData.stars 456) s

theorem tags456 : row456.agrees = true := by kernel_check_true

private theorem part456_0 : Segment (row456.fastSlot terminal456) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part456_4 : Segment (row456.fastSlot terminal456) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part456_8 : Segment (row456.fastSlot terminal456) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part456_12 : Segment (row456.fastSlot terminal456) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part456_16 : Segment (row456.fastSlot terminal456) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part456_20 : Segment (row456.fastSlot terminal456) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part456_24 : Segment (row456.fastSlot terminal456) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part456_28 : Segment (row456.fastSlot terminal456) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part456_32 : Segment (row456.fastSlot terminal456) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part456_36 : Segment (row456.fastSlot terminal456) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part456_40 : Segment (row456.fastSlot terminal456) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part456_44 : Segment (row456.fastSlot terminal456) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part456_48 : Segment (row456.fastSlot terminal456) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part456_52 : Segment (row456.fastSlot terminal456) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part456_56 : Segment (row456.fastSlot terminal456) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part456_60 : Segment (row456.fastSlot terminal456) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay456 : row456.run terminal456 = true :=
  row456.run_of_fast_segment (by decide) terminal456 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part456_0 part456_4) (combine part456_8 part456_12)) (combine (combine part456_16 part456_20) (combine part456_24 part456_28))) (combine (combine (combine part456_32 part456_36) (combine part456_40 part456_44)) (combine (combine part456_48 part456_52) (combine part456_56 part456_60))))

end Levine.RankThreeLowCharts
