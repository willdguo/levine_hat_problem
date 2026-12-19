import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal637 (_ : Nat) (s : List Nat) := index637.lookupStars (RankThreeLowData.stars 637) s

theorem tags637 : row637.agrees = true := by kernel_check_true

private theorem part637_0 : Segment (row637.fastSlot terminal637) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part637_4 : Segment (row637.fastSlot terminal637) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part637_8 : Segment (row637.fastSlot terminal637) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part637_12 : Segment (row637.fastSlot terminal637) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part637_16 : Segment (row637.fastSlot terminal637) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part637_20 : Segment (row637.fastSlot terminal637) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part637_24 : Segment (row637.fastSlot terminal637) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part637_28 : Segment (row637.fastSlot terminal637) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part637_32 : Segment (row637.fastSlot terminal637) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part637_36 : Segment (row637.fastSlot terminal637) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part637_40 : Segment (row637.fastSlot terminal637) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part637_44 : Segment (row637.fastSlot terminal637) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part637_48 : Segment (row637.fastSlot terminal637) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part637_52 : Segment (row637.fastSlot terminal637) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part637_56 : Segment (row637.fastSlot terminal637) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part637_60 : Segment (row637.fastSlot terminal637) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay637 : row637.run terminal637 = true :=
  row637.run_of_fast_segment (by decide) terminal637 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part637_0 part637_4) (combine part637_8 part637_12)) (combine (combine part637_16 part637_20) (combine part637_24 part637_28))) (combine (combine (combine part637_32 part637_36) (combine part637_40 part637_44)) (combine (combine part637_48 part637_52) (combine part637_56 part637_60))))

end Levine.RankThreeLowCharts
