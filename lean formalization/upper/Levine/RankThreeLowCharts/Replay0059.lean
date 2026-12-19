import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal59 (_ : Nat) (s : List Nat) := index59.lookupStars (RankThreeLowData.stars 59) s

theorem tags59 : row59.agrees = true := by kernel_check_true

private theorem part59_0 : Segment (row59.fastSlot terminal59) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part59_4 : Segment (row59.fastSlot terminal59) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part59_8 : Segment (row59.fastSlot terminal59) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part59_12 : Segment (row59.fastSlot terminal59) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part59_16 : Segment (row59.fastSlot terminal59) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part59_20 : Segment (row59.fastSlot terminal59) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part59_24 : Segment (row59.fastSlot terminal59) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part59_28 : Segment (row59.fastSlot terminal59) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part59_32 : Segment (row59.fastSlot terminal59) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part59_36 : Segment (row59.fastSlot terminal59) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part59_40 : Segment (row59.fastSlot terminal59) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part59_44 : Segment (row59.fastSlot terminal59) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part59_48 : Segment (row59.fastSlot terminal59) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part59_52 : Segment (row59.fastSlot terminal59) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part59_56 : Segment (row59.fastSlot terminal59) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part59_60 : Segment (row59.fastSlot terminal59) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay59 : row59.run terminal59 = true :=
  row59.run_of_fast_segment (by decide) terminal59 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part59_0 part59_4) (combine part59_8 part59_12)) (combine (combine part59_16 part59_20) (combine part59_24 part59_28))) (combine (combine (combine part59_32 part59_36) (combine part59_40 part59_44)) (combine (combine part59_48 part59_52) (combine part59_56 part59_60))))

end Levine.RankThreeLowCharts
