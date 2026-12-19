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

def terminal84 (_ : Nat) (s : List Nat) := index84.lookupStars (RankThreeLowData.stars 84) s

theorem tags84 : row84.agrees = true := by kernel_check_true

private theorem part84_0 : Segment (row84.fastSlot terminal84) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part84_4 : Segment (row84.fastSlot terminal84) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part84_8 : Segment (row84.fastSlot terminal84) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part84_12 : Segment (row84.fastSlot terminal84) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part84_16 : Segment (row84.fastSlot terminal84) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part84_20 : Segment (row84.fastSlot terminal84) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part84_24 : Segment (row84.fastSlot terminal84) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part84_28 : Segment (row84.fastSlot terminal84) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part84_32 : Segment (row84.fastSlot terminal84) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part84_36 : Segment (row84.fastSlot terminal84) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part84_40 : Segment (row84.fastSlot terminal84) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part84_44 : Segment (row84.fastSlot terminal84) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part84_48 : Segment (row84.fastSlot terminal84) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part84_52 : Segment (row84.fastSlot terminal84) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part84_56 : Segment (row84.fastSlot terminal84) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part84_60 : Segment (row84.fastSlot terminal84) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay84 : row84.run terminal84 = true :=
  row84.run_of_fast_segment (by decide) terminal84 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part84_0 part84_4) (combine part84_8 part84_12)) (combine (combine part84_16 part84_20) (combine part84_24 part84_28))) (combine (combine (combine part84_32 part84_36) (combine part84_40 part84_44)) (combine (combine part84_48 part84_52) (combine part84_56 part84_60))))

end Levine.RankThreeLowCharts
