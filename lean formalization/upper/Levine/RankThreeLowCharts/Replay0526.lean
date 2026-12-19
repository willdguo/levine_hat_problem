import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal526 (_ : Nat) (s : List Nat) := index526.lookupStars (RankThreeLowData.stars 526) s

theorem tags526 : row526.agrees = true := by kernel_check_true

private theorem part526_0 : Segment (row526.fastSlot terminal526) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part526_4 : Segment (row526.fastSlot terminal526) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part526_8 : Segment (row526.fastSlot terminal526) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part526_12 : Segment (row526.fastSlot terminal526) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part526_16 : Segment (row526.fastSlot terminal526) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part526_20 : Segment (row526.fastSlot terminal526) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part526_24 : Segment (row526.fastSlot terminal526) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part526_28 : Segment (row526.fastSlot terminal526) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part526_32 : Segment (row526.fastSlot terminal526) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part526_36 : Segment (row526.fastSlot terminal526) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part526_40 : Segment (row526.fastSlot terminal526) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part526_44 : Segment (row526.fastSlot terminal526) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part526_48 : Segment (row526.fastSlot terminal526) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part526_52 : Segment (row526.fastSlot terminal526) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part526_56 : Segment (row526.fastSlot terminal526) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part526_60 : Segment (row526.fastSlot terminal526) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay526 : row526.run terminal526 = true :=
  row526.run_of_fast_segment (by decide) terminal526 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part526_0 part526_4) (combine part526_8 part526_12)) (combine (combine part526_16 part526_20) (combine part526_24 part526_28))) (combine (combine (combine part526_32 part526_36) (combine part526_40 part526_44)) (combine (combine part526_48 part526_52) (combine part526_56 part526_60))))

end Levine.RankThreeLowCharts
