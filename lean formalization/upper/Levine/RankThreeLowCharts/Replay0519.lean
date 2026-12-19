import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data30
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal519 (_ : Nat) (s : List Nat) := index519.lookupStars (RankThreeLowData.stars 519) s

theorem tags519 : row519.agrees = true := by kernel_check_true

private theorem part519_0 : Segment (row519.fastSlot terminal519) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part519_4 : Segment (row519.fastSlot terminal519) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part519_8 : Segment (row519.fastSlot terminal519) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part519_12 : Segment (row519.fastSlot terminal519) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part519_16 : Segment (row519.fastSlot terminal519) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part519_20 : Segment (row519.fastSlot terminal519) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part519_24 : Segment (row519.fastSlot terminal519) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part519_28 : Segment (row519.fastSlot terminal519) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part519_32 : Segment (row519.fastSlot terminal519) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part519_36 : Segment (row519.fastSlot terminal519) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part519_40 : Segment (row519.fastSlot terminal519) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part519_44 : Segment (row519.fastSlot terminal519) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part519_48 : Segment (row519.fastSlot terminal519) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part519_52 : Segment (row519.fastSlot terminal519) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part519_56 : Segment (row519.fastSlot terminal519) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part519_60 : Segment (row519.fastSlot terminal519) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay519 : row519.run terminal519 = true :=
  row519.run_of_fast_segment (by decide) terminal519 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part519_0 part519_4) (combine part519_8 part519_12)) (combine (combine part519_16 part519_20) (combine part519_24 part519_28))) (combine (combine (combine part519_32 part519_36) (combine part519_40 part519_44)) (combine (combine part519_48 part519_52) (combine part519_56 part519_60))))

end Levine.RankThreeLowCharts
