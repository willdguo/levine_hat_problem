import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal73 (_ : Nat) (s : List Nat) := index73.lookupStars (RankThreeLowData.stars 73) s

theorem tags73 : row73.agrees = true := by kernel_check_true

private theorem part73_0 : Segment (row73.fastSlot terminal73) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part73_4 : Segment (row73.fastSlot terminal73) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part73_8 : Segment (row73.fastSlot terminal73) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part73_12 : Segment (row73.fastSlot terminal73) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part73_16 : Segment (row73.fastSlot terminal73) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part73_20 : Segment (row73.fastSlot terminal73) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part73_24 : Segment (row73.fastSlot terminal73) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part73_28 : Segment (row73.fastSlot terminal73) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part73_32 : Segment (row73.fastSlot terminal73) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part73_36 : Segment (row73.fastSlot terminal73) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part73_40 : Segment (row73.fastSlot terminal73) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part73_44 : Segment (row73.fastSlot terminal73) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part73_48 : Segment (row73.fastSlot terminal73) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part73_52 : Segment (row73.fastSlot terminal73) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part73_56 : Segment (row73.fastSlot terminal73) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part73_60 : Segment (row73.fastSlot terminal73) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay73 : row73.run terminal73 = true :=
  row73.run_of_fast_segment (by decide) terminal73 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part73_0 part73_4) (combine part73_8 part73_12)) (combine (combine part73_16 part73_20) (combine part73_24 part73_28))) (combine (combine (combine part73_32 part73_36) (combine part73_40 part73_44)) (combine (combine part73_48 part73_52) (combine part73_56 part73_60))))

end Levine.RankThreeLowCharts
