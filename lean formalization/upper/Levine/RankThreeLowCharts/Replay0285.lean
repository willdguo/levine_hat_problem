import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data16
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal285 (_ : Nat) (s : List Nat) := index285.lookupStars (RankThreeLowData.stars 285) s

theorem tags285 : row285.agrees = true := by kernel_check_true

private theorem part285_0 : Segment (row285.fastSlot terminal285) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part285_4 : Segment (row285.fastSlot terminal285) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part285_8 : Segment (row285.fastSlot terminal285) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part285_12 : Segment (row285.fastSlot terminal285) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part285_16 : Segment (row285.fastSlot terminal285) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part285_20 : Segment (row285.fastSlot terminal285) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part285_24 : Segment (row285.fastSlot terminal285) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part285_28 : Segment (row285.fastSlot terminal285) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part285_32 : Segment (row285.fastSlot terminal285) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part285_36 : Segment (row285.fastSlot terminal285) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part285_40 : Segment (row285.fastSlot terminal285) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part285_44 : Segment (row285.fastSlot terminal285) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part285_48 : Segment (row285.fastSlot terminal285) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part285_52 : Segment (row285.fastSlot terminal285) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part285_56 : Segment (row285.fastSlot terminal285) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part285_60 : Segment (row285.fastSlot terminal285) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay285 : row285.run terminal285 = true :=
  row285.run_of_fast_segment (by decide) terminal285 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part285_0 part285_4) (combine part285_8 part285_12)) (combine (combine part285_16 part285_20) (combine part285_24 part285_28))) (combine (combine (combine part285_32 part285_36) (combine part285_40 part285_44)) (combine (combine part285_48 part285_52) (combine part285_56 part285_60))))

end Levine.RankThreeLowCharts
