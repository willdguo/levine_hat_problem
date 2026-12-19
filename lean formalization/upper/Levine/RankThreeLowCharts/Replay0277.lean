import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal277 (_ : Nat) (s : List Nat) := index277.lookupStars (RankThreeLowData.stars 277) s

theorem tags277 : row277.agrees = true := by kernel_check_true

private theorem part277_0 : Segment (row277.fastSlot terminal277) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part277_4 : Segment (row277.fastSlot terminal277) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part277_8 : Segment (row277.fastSlot terminal277) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part277_12 : Segment (row277.fastSlot terminal277) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part277_16 : Segment (row277.fastSlot terminal277) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part277_20 : Segment (row277.fastSlot terminal277) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part277_24 : Segment (row277.fastSlot terminal277) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part277_28 : Segment (row277.fastSlot terminal277) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part277_32 : Segment (row277.fastSlot terminal277) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part277_36 : Segment (row277.fastSlot terminal277) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part277_40 : Segment (row277.fastSlot terminal277) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part277_44 : Segment (row277.fastSlot terminal277) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part277_48 : Segment (row277.fastSlot terminal277) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part277_52 : Segment (row277.fastSlot terminal277) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part277_56 : Segment (row277.fastSlot terminal277) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part277_60 : Segment (row277.fastSlot terminal277) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay277 : row277.run terminal277 = true :=
  row277.run_of_fast_segment (by decide) terminal277 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part277_0 part277_4) (combine part277_8 part277_12)) (combine (combine part277_16 part277_20) (combine part277_24 part277_28))) (combine (combine (combine part277_32 part277_36) (combine part277_40 part277_44)) (combine (combine part277_48 part277_52) (combine part277_56 part277_60))))

end Levine.RankThreeLowCharts
