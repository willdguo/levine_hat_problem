import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data15
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal274 (_ : Nat) (s : List Nat) := index274.lookupStars (RankThreeLowData.stars 274) s

theorem tags274 : row274.agrees = true := by kernel_check_true

private theorem part274_0 : Segment (row274.fastSlot terminal274) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part274_4 : Segment (row274.fastSlot terminal274) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part274_8 : Segment (row274.fastSlot terminal274) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part274_12 : Segment (row274.fastSlot terminal274) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part274_16 : Segment (row274.fastSlot terminal274) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part274_20 : Segment (row274.fastSlot terminal274) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part274_24 : Segment (row274.fastSlot terminal274) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part274_28 : Segment (row274.fastSlot terminal274) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part274_32 : Segment (row274.fastSlot terminal274) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part274_36 : Segment (row274.fastSlot terminal274) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part274_40 : Segment (row274.fastSlot terminal274) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part274_44 : Segment (row274.fastSlot terminal274) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part274_48 : Segment (row274.fastSlot terminal274) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part274_52 : Segment (row274.fastSlot terminal274) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part274_56 : Segment (row274.fastSlot terminal274) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part274_60 : Segment (row274.fastSlot terminal274) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay274 : row274.run terminal274 = true :=
  row274.run_of_fast_segment (by decide) terminal274 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part274_0 part274_4) (combine part274_8 part274_12)) (combine (combine part274_16 part274_20) (combine part274_24 part274_28))) (combine (combine (combine part274_32 part274_36) (combine part274_40 part274_44)) (combine (combine part274_48 part274_52) (combine part274_56 part274_60))))

end Levine.RankThreeLowCharts
