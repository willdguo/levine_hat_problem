import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal770 (_ : Nat) (s : List Nat) := index770.lookupStars (RankThreeLowData.stars 770) s

theorem tags770 : row770.agrees = true := by kernel_check_true

private theorem part770_0 : Segment (row770.fastSlot terminal770) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part770_4 : Segment (row770.fastSlot terminal770) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part770_8 : Segment (row770.fastSlot terminal770) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part770_12 : Segment (row770.fastSlot terminal770) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part770_16 : Segment (row770.fastSlot terminal770) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part770_20 : Segment (row770.fastSlot terminal770) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part770_24 : Segment (row770.fastSlot terminal770) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part770_28 : Segment (row770.fastSlot terminal770) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part770_32 : Segment (row770.fastSlot terminal770) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part770_36 : Segment (row770.fastSlot terminal770) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part770_40 : Segment (row770.fastSlot terminal770) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part770_44 : Segment (row770.fastSlot terminal770) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part770_48 : Segment (row770.fastSlot terminal770) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part770_52 : Segment (row770.fastSlot terminal770) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part770_56 : Segment (row770.fastSlot terminal770) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part770_60 : Segment (row770.fastSlot terminal770) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay770 : row770.run terminal770 = true :=
  row770.run_of_fast_segment (by decide) terminal770 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part770_0 part770_4) (combine part770_8 part770_12)) (combine (combine part770_16 part770_20) (combine part770_24 part770_28))) (combine (combine (combine part770_32 part770_36) (combine part770_40 part770_44)) (combine (combine part770_48 part770_52) (combine part770_56 part770_60))))

end Levine.RankThreeLowCharts
