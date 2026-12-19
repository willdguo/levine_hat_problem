import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal488 (_ : Nat) (s : List Nat) := index488.lookupStars (RankThreeLowData.stars 488) s

theorem tags488 : row488.agrees = true := by kernel_check_true

private theorem part488_0 : Segment (row488.fastSlot terminal488) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part488_4 : Segment (row488.fastSlot terminal488) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part488_8 : Segment (row488.fastSlot terminal488) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part488_12 : Segment (row488.fastSlot terminal488) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part488_16 : Segment (row488.fastSlot terminal488) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part488_20 : Segment (row488.fastSlot terminal488) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part488_24 : Segment (row488.fastSlot terminal488) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part488_28 : Segment (row488.fastSlot terminal488) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part488_32 : Segment (row488.fastSlot terminal488) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part488_36 : Segment (row488.fastSlot terminal488) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part488_40 : Segment (row488.fastSlot terminal488) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part488_44 : Segment (row488.fastSlot terminal488) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part488_48 : Segment (row488.fastSlot terminal488) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part488_52 : Segment (row488.fastSlot terminal488) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part488_56 : Segment (row488.fastSlot terminal488) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part488_60 : Segment (row488.fastSlot terminal488) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay488 : row488.run terminal488 = true :=
  row488.run_of_fast_segment (by decide) terminal488 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part488_0 part488_4) (combine part488_8 part488_12)) (combine (combine part488_16 part488_20) (combine part488_24 part488_28))) (combine (combine (combine part488_32 part488_36) (combine part488_40 part488_44)) (combine (combine part488_48 part488_52) (combine part488_56 part488_60))))

end Levine.RankThreeLowCharts
