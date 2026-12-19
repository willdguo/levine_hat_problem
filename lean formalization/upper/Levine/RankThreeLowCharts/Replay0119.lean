import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data08
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal119 (_ : Nat) (s : List Nat) := index119.lookupStars (RankThreeLowData.stars 119) s

theorem tags119 : row119.agrees = true := by kernel_check_true

private theorem part119_0 : Segment (row119.fastSlot terminal119) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part119_4 : Segment (row119.fastSlot terminal119) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part119_8 : Segment (row119.fastSlot terminal119) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part119_12 : Segment (row119.fastSlot terminal119) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part119_16 : Segment (row119.fastSlot terminal119) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part119_20 : Segment (row119.fastSlot terminal119) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part119_24 : Segment (row119.fastSlot terminal119) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part119_28 : Segment (row119.fastSlot terminal119) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part119_32 : Segment (row119.fastSlot terminal119) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part119_36 : Segment (row119.fastSlot terminal119) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part119_40 : Segment (row119.fastSlot terminal119) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part119_44 : Segment (row119.fastSlot terminal119) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part119_48 : Segment (row119.fastSlot terminal119) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part119_52 : Segment (row119.fastSlot terminal119) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part119_56 : Segment (row119.fastSlot terminal119) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part119_60 : Segment (row119.fastSlot terminal119) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay119 : row119.run terminal119 = true :=
  row119.run_of_fast_segment (by decide) terminal119 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part119_0 part119_4) (combine part119_8 part119_12)) (combine (combine part119_16 part119_20) (combine part119_24 part119_28))) (combine (combine (combine part119_32 part119_36) (combine part119_40 part119_44)) (combine (combine part119_48 part119_52) (combine part119_56 part119_60))))

end Levine.RankThreeLowCharts
