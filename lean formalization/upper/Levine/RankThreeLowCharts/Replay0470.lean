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

def terminal470 (_ : Nat) (s : List Nat) := index470.lookupStars (RankThreeLowData.stars 470) s

theorem tags470 : row470.agrees = true := by kernel_check_true

private theorem part470_0 : Segment (row470.fastSlot terminal470) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part470_4 : Segment (row470.fastSlot terminal470) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part470_8 : Segment (row470.fastSlot terminal470) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part470_12 : Segment (row470.fastSlot terminal470) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part470_16 : Segment (row470.fastSlot terminal470) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part470_20 : Segment (row470.fastSlot terminal470) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part470_24 : Segment (row470.fastSlot terminal470) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part470_28 : Segment (row470.fastSlot terminal470) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part470_32 : Segment (row470.fastSlot terminal470) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part470_36 : Segment (row470.fastSlot terminal470) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part470_40 : Segment (row470.fastSlot terminal470) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part470_44 : Segment (row470.fastSlot terminal470) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part470_48 : Segment (row470.fastSlot terminal470) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part470_52 : Segment (row470.fastSlot terminal470) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part470_56 : Segment (row470.fastSlot terminal470) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part470_60 : Segment (row470.fastSlot terminal470) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay470 : row470.run terminal470 = true :=
  row470.run_of_fast_segment (by decide) terminal470 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part470_0 part470_4) (combine part470_8 part470_12)) (combine (combine part470_16 part470_20) (combine part470_24 part470_28))) (combine (combine (combine part470_32 part470_36) (combine part470_40 part470_44)) (combine (combine part470_48 part470_52) (combine part470_56 part470_60))))

end Levine.RankThreeLowCharts
