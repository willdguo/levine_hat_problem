import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data02
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal31 (_ : Nat) (s : List Nat) := index31.lookupStars (RankThreeLowData.stars 31) s

theorem tags31 : row31.agrees = true := by kernel_check_true

private theorem part31_0 : Segment (row31.fastSlot terminal31) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part31_4 : Segment (row31.fastSlot terminal31) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part31_8 : Segment (row31.fastSlot terminal31) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part31_12 : Segment (row31.fastSlot terminal31) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part31_16 : Segment (row31.fastSlot terminal31) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part31_20 : Segment (row31.fastSlot terminal31) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part31_24 : Segment (row31.fastSlot terminal31) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part31_28 : Segment (row31.fastSlot terminal31) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part31_32 : Segment (row31.fastSlot terminal31) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part31_36 : Segment (row31.fastSlot terminal31) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part31_40 : Segment (row31.fastSlot terminal31) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part31_44 : Segment (row31.fastSlot terminal31) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part31_48 : Segment (row31.fastSlot terminal31) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part31_52 : Segment (row31.fastSlot terminal31) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part31_56 : Segment (row31.fastSlot terminal31) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part31_60 : Segment (row31.fastSlot terminal31) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay31 : row31.run terminal31 = true :=
  row31.run_of_fast_segment (by decide) terminal31 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part31_0 part31_4) (combine part31_8 part31_12)) (combine (combine part31_16 part31_20) (combine part31_24 part31_28))) (combine (combine (combine part31_32 part31_36) (combine part31_40 part31_44)) (combine (combine part31_48 part31_52) (combine part31_56 part31_60))))

end Levine.RankThreeLowCharts
