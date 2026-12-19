import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal906 (_ : Nat) (s : List Nat) := index906.lookupStars (RankThreeLowData.stars 906) s

theorem tags906 : row906.agrees = true := by kernel_check_true

private theorem part906_0 : Segment (row906.fastSlot terminal906) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part906_4 : Segment (row906.fastSlot terminal906) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part906_8 : Segment (row906.fastSlot terminal906) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part906_12 : Segment (row906.fastSlot terminal906) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part906_16 : Segment (row906.fastSlot terminal906) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part906_20 : Segment (row906.fastSlot terminal906) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part906_24 : Segment (row906.fastSlot terminal906) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part906_28 : Segment (row906.fastSlot terminal906) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part906_32 : Segment (row906.fastSlot terminal906) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part906_36 : Segment (row906.fastSlot terminal906) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part906_40 : Segment (row906.fastSlot terminal906) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part906_44 : Segment (row906.fastSlot terminal906) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part906_48 : Segment (row906.fastSlot terminal906) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part906_52 : Segment (row906.fastSlot terminal906) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part906_56 : Segment (row906.fastSlot terminal906) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part906_60 : Segment (row906.fastSlot terminal906) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay906 : row906.run terminal906 = true :=
  row906.run_of_fast_segment (by decide) terminal906 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part906_0 part906_4) (combine part906_8 part906_12)) (combine (combine part906_16 part906_20) (combine part906_24 part906_28))) (combine (combine (combine part906_32 part906_36) (combine part906_40 part906_44)) (combine (combine part906_48 part906_52) (combine part906_56 part906_60))))

end Levine.RankThreeLowCharts
