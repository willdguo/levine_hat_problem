import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal359 (_ : Nat) (s : List Nat) := index359.lookupStars (RankThreeLowData.stars 359) s

theorem tags359 : row359.agrees = true := by kernel_check_true

private theorem part359_0 : Segment (row359.fastSlot terminal359) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part359_4 : Segment (row359.fastSlot terminal359) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part359_8 : Segment (row359.fastSlot terminal359) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part359_12 : Segment (row359.fastSlot terminal359) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part359_16 : Segment (row359.fastSlot terminal359) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part359_20 : Segment (row359.fastSlot terminal359) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part359_24 : Segment (row359.fastSlot terminal359) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part359_28 : Segment (row359.fastSlot terminal359) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part359_32 : Segment (row359.fastSlot terminal359) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part359_36 : Segment (row359.fastSlot terminal359) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part359_40 : Segment (row359.fastSlot terminal359) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part359_44 : Segment (row359.fastSlot terminal359) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part359_48 : Segment (row359.fastSlot terminal359) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part359_52 : Segment (row359.fastSlot terminal359) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part359_56 : Segment (row359.fastSlot terminal359) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part359_60 : Segment (row359.fastSlot terminal359) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay359 : row359.run terminal359 = true :=
  row359.run_of_fast_segment (by decide) terminal359 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part359_0 part359_4) (combine part359_8 part359_12)) (combine (combine part359_16 part359_20) (combine part359_24 part359_28))) (combine (combine (combine part359_32 part359_36) (combine part359_40 part359_44)) (combine (combine part359_48 part359_52) (combine part359_56 part359_60))))

end Levine.RankThreeLowCharts
