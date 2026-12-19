import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal808 (_ : Nat) (s : List Nat) := index808.lookupStars (RankThreeLowData.stars 808) s

theorem tags808 : row808.agrees = true := by kernel_check_true

private theorem part808_0 : Segment (row808.fastSlot terminal808) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part808_4 : Segment (row808.fastSlot terminal808) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part808_8 : Segment (row808.fastSlot terminal808) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part808_12 : Segment (row808.fastSlot terminal808) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part808_16 : Segment (row808.fastSlot terminal808) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part808_20 : Segment (row808.fastSlot terminal808) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part808_24 : Segment (row808.fastSlot terminal808) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part808_28 : Segment (row808.fastSlot terminal808) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part808_32 : Segment (row808.fastSlot terminal808) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part808_36 : Segment (row808.fastSlot terminal808) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part808_40 : Segment (row808.fastSlot terminal808) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part808_44 : Segment (row808.fastSlot terminal808) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part808_48 : Segment (row808.fastSlot terminal808) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part808_52 : Segment (row808.fastSlot terminal808) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part808_56 : Segment (row808.fastSlot terminal808) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part808_60 : Segment (row808.fastSlot terminal808) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay808 : row808.run terminal808 = true :=
  row808.run_of_fast_segment (by decide) terminal808 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part808_0 part808_4) (combine part808_8 part808_12)) (combine (combine part808_16 part808_20) (combine part808_24 part808_28))) (combine (combine (combine part808_32 part808_36) (combine part808_40 part808_44)) (combine (combine part808_48 part808_52) (combine part808_56 part808_60))))

end Levine.RankThreeLowCharts
