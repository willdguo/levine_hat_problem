import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data07
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal103 (_ : Nat) (s : List Nat) := index103.lookupStars (RankThreeLowData.stars 103) s

theorem tags103 : row103.agrees = true := by kernel_check_true

private theorem part103_0 : Segment (row103.fastSlot terminal103) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part103_4 : Segment (row103.fastSlot terminal103) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part103_8 : Segment (row103.fastSlot terminal103) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part103_12 : Segment (row103.fastSlot terminal103) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part103_16 : Segment (row103.fastSlot terminal103) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part103_20 : Segment (row103.fastSlot terminal103) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part103_24 : Segment (row103.fastSlot terminal103) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part103_28 : Segment (row103.fastSlot terminal103) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part103_32 : Segment (row103.fastSlot terminal103) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part103_36 : Segment (row103.fastSlot terminal103) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part103_40 : Segment (row103.fastSlot terminal103) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part103_44 : Segment (row103.fastSlot terminal103) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part103_48 : Segment (row103.fastSlot terminal103) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part103_52 : Segment (row103.fastSlot terminal103) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part103_56 : Segment (row103.fastSlot terminal103) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part103_60 : Segment (row103.fastSlot terminal103) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay103 : row103.run terminal103 = true :=
  row103.run_of_fast_segment (by decide) terminal103 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part103_0 part103_4) (combine part103_8 part103_12)) (combine (combine part103_16 part103_20) (combine part103_24 part103_28))) (combine (combine (combine part103_32 part103_36) (combine part103_40 part103_44)) (combine (combine part103_48 part103_52) (combine part103_56 part103_60))))

end Levine.RankThreeLowCharts
