import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal915 (_ : Nat) (s : List Nat) := index915.lookupStars (RankThreeLowData.stars 915) s

theorem tags915 : row915.agrees = true := by kernel_check_true

private theorem part915_0 : Segment (row915.fastSlot terminal915) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part915_4 : Segment (row915.fastSlot terminal915) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part915_8 : Segment (row915.fastSlot terminal915) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part915_12 : Segment (row915.fastSlot terminal915) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part915_16 : Segment (row915.fastSlot terminal915) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part915_20 : Segment (row915.fastSlot terminal915) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part915_24 : Segment (row915.fastSlot terminal915) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part915_28 : Segment (row915.fastSlot terminal915) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part915_32 : Segment (row915.fastSlot terminal915) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part915_36 : Segment (row915.fastSlot terminal915) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part915_40 : Segment (row915.fastSlot terminal915) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part915_44 : Segment (row915.fastSlot terminal915) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part915_48 : Segment (row915.fastSlot terminal915) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part915_52 : Segment (row915.fastSlot terminal915) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part915_56 : Segment (row915.fastSlot terminal915) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part915_60 : Segment (row915.fastSlot terminal915) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay915 : row915.run terminal915 = true :=
  row915.run_of_fast_segment (by decide) terminal915 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part915_0 part915_4) (combine part915_8 part915_12)) (combine (combine part915_16 part915_20) (combine part915_24 part915_28))) (combine (combine (combine part915_32 part915_36) (combine part915_40 part915_44)) (combine (combine part915_48 part915_52) (combine part915_56 part915_60))))

end Levine.RankThreeLowCharts
