import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data05
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal83 (_ : Nat) (s : List Nat) := index83.lookupStars (RankThreeLowData.stars 83) s

theorem tags83 : row83.agrees = true := by kernel_check_true

private theorem part83_0 : Segment (row83.fastSlot terminal83) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part83_4 : Segment (row83.fastSlot terminal83) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part83_8 : Segment (row83.fastSlot terminal83) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part83_12 : Segment (row83.fastSlot terminal83) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part83_16 : Segment (row83.fastSlot terminal83) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part83_20 : Segment (row83.fastSlot terminal83) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part83_24 : Segment (row83.fastSlot terminal83) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part83_28 : Segment (row83.fastSlot terminal83) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part83_32 : Segment (row83.fastSlot terminal83) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part83_36 : Segment (row83.fastSlot terminal83) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part83_40 : Segment (row83.fastSlot terminal83) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part83_44 : Segment (row83.fastSlot terminal83) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part83_48 : Segment (row83.fastSlot terminal83) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part83_52 : Segment (row83.fastSlot terminal83) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part83_56 : Segment (row83.fastSlot terminal83) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part83_60 : Segment (row83.fastSlot terminal83) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay83 : row83.run terminal83 = true :=
  row83.run_of_fast_segment (by decide) terminal83 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part83_0 part83_4) (combine part83_8 part83_12)) (combine (combine part83_16 part83_20) (combine part83_24 part83_28))) (combine (combine (combine part83_32 part83_36) (combine part83_40 part83_44)) (combine (combine part83_48 part83_52) (combine part83_56 part83_60))))

end Levine.RankThreeLowCharts
