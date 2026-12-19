import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data06
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal85 (_ : Nat) (s : List Nat) := index85.lookupStars (RankThreeLowData.stars 85) s

theorem tags85 : row85.agrees = true := by kernel_check_true

private theorem part85_0 : Segment (row85.fastSlot terminal85) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part85_4 : Segment (row85.fastSlot terminal85) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part85_8 : Segment (row85.fastSlot terminal85) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part85_12 : Segment (row85.fastSlot terminal85) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part85_16 : Segment (row85.fastSlot terminal85) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part85_20 : Segment (row85.fastSlot terminal85) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part85_24 : Segment (row85.fastSlot terminal85) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part85_28 : Segment (row85.fastSlot terminal85) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part85_32 : Segment (row85.fastSlot terminal85) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part85_36 : Segment (row85.fastSlot terminal85) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part85_40 : Segment (row85.fastSlot terminal85) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part85_44 : Segment (row85.fastSlot terminal85) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part85_48 : Segment (row85.fastSlot terminal85) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part85_52 : Segment (row85.fastSlot terminal85) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part85_56 : Segment (row85.fastSlot terminal85) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part85_60 : Segment (row85.fastSlot terminal85) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay85 : row85.run terminal85 = true :=
  row85.run_of_fast_segment (by decide) terminal85 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part85_0 part85_4) (combine part85_8 part85_12)) (combine (combine part85_16 part85_20) (combine part85_24 part85_28))) (combine (combine (combine part85_32 part85_36) (combine part85_40 part85_44)) (combine (combine part85_48 part85_52) (combine part85_56 part85_60))))

end Levine.RankThreeLowCharts
