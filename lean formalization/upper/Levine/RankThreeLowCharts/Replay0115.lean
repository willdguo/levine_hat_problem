import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal115 (_ : Nat) (s : List Nat) := index115.lookupStars (RankThreeLowData.stars 115) s

theorem tags115 : row115.agrees = true := by kernel_check_true

private theorem part115_0 : Segment (row115.fastSlot terminal115) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part115_4 : Segment (row115.fastSlot terminal115) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part115_8 : Segment (row115.fastSlot terminal115) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part115_12 : Segment (row115.fastSlot terminal115) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part115_16 : Segment (row115.fastSlot terminal115) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part115_20 : Segment (row115.fastSlot terminal115) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part115_24 : Segment (row115.fastSlot terminal115) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part115_28 : Segment (row115.fastSlot terminal115) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part115_32 : Segment (row115.fastSlot terminal115) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part115_36 : Segment (row115.fastSlot terminal115) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part115_40 : Segment (row115.fastSlot terminal115) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part115_44 : Segment (row115.fastSlot terminal115) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part115_48 : Segment (row115.fastSlot terminal115) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part115_52 : Segment (row115.fastSlot terminal115) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part115_56 : Segment (row115.fastSlot terminal115) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part115_60 : Segment (row115.fastSlot terminal115) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay115 : row115.run terminal115 = true :=
  row115.run_of_fast_segment (by decide) terminal115 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part115_0 part115_4) (combine part115_8 part115_12)) (combine (combine part115_16 part115_20) (combine part115_24 part115_28))) (combine (combine (combine part115_32 part115_36) (combine part115_40 part115_44)) (combine (combine part115_48 part115_52) (combine part115_56 part115_60))))

end Levine.RankThreeLowCharts
