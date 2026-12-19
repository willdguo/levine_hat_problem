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

def terminal634 (_ : Nat) (s : List Nat) := index634.lookupStars (RankThreeLowData.stars 634) s

theorem tags634 : row634.agrees = true := by kernel_check_true

private theorem part634_0 : Segment (row634.fastSlot terminal634) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part634_4 : Segment (row634.fastSlot terminal634) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part634_8 : Segment (row634.fastSlot terminal634) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part634_12 : Segment (row634.fastSlot terminal634) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part634_16 : Segment (row634.fastSlot terminal634) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part634_20 : Segment (row634.fastSlot terminal634) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part634_24 : Segment (row634.fastSlot terminal634) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part634_28 : Segment (row634.fastSlot terminal634) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part634_32 : Segment (row634.fastSlot terminal634) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part634_36 : Segment (row634.fastSlot terminal634) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part634_40 : Segment (row634.fastSlot terminal634) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part634_44 : Segment (row634.fastSlot terminal634) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part634_48 : Segment (row634.fastSlot terminal634) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part634_52 : Segment (row634.fastSlot terminal634) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part634_56 : Segment (row634.fastSlot terminal634) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part634_60 : Segment (row634.fastSlot terminal634) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay634 : row634.run terminal634 = true :=
  row634.run_of_fast_segment (by decide) terminal634 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part634_0 part634_4) (combine part634_8 part634_12)) (combine (combine part634_16 part634_20) (combine part634_24 part634_28))) (combine (combine (combine part634_32 part634_36) (combine part634_40 part634_44)) (combine (combine part634_48 part634_52) (combine part634_56 part634_60))))

end Levine.RankThreeLowCharts
