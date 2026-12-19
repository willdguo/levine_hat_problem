import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data27
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal454 (_ : Nat) (s : List Nat) := index454.lookupStars (RankThreeLowData.stars 454) s

theorem tags454 : row454.agrees = true := by kernel_check_true

private theorem part454_0 : Segment (row454.fastSlot terminal454) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part454_4 : Segment (row454.fastSlot terminal454) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part454_8 : Segment (row454.fastSlot terminal454) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part454_12 : Segment (row454.fastSlot terminal454) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part454_16 : Segment (row454.fastSlot terminal454) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part454_20 : Segment (row454.fastSlot terminal454) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part454_24 : Segment (row454.fastSlot terminal454) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part454_28 : Segment (row454.fastSlot terminal454) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part454_32 : Segment (row454.fastSlot terminal454) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part454_36 : Segment (row454.fastSlot terminal454) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part454_40 : Segment (row454.fastSlot terminal454) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part454_44 : Segment (row454.fastSlot terminal454) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part454_48 : Segment (row454.fastSlot terminal454) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part454_52 : Segment (row454.fastSlot terminal454) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part454_56 : Segment (row454.fastSlot terminal454) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part454_60 : Segment (row454.fastSlot terminal454) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay454 : row454.run terminal454 = true :=
  row454.run_of_fast_segment (by decide) terminal454 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part454_0 part454_4) (combine part454_8 part454_12)) (combine (combine part454_16 part454_20) (combine part454_24 part454_28))) (combine (combine (combine part454_32 part454_36) (combine part454_40 part454_44)) (combine (combine part454_48 part454_52) (combine part454_56 part454_60))))

end Levine.RankThreeLowCharts
