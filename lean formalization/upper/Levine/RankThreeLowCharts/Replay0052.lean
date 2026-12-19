import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal52 (_ : Nat) (s : List Nat) := index52.lookupStars (RankThreeLowData.stars 52) s

theorem tags52 : row52.agrees = true := by kernel_check_true

private theorem part52_0 : Segment (row52.fastSlot terminal52) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part52_4 : Segment (row52.fastSlot terminal52) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part52_8 : Segment (row52.fastSlot terminal52) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part52_12 : Segment (row52.fastSlot terminal52) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part52_16 : Segment (row52.fastSlot terminal52) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part52_20 : Segment (row52.fastSlot terminal52) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part52_24 : Segment (row52.fastSlot terminal52) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part52_28 : Segment (row52.fastSlot terminal52) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part52_32 : Segment (row52.fastSlot terminal52) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part52_36 : Segment (row52.fastSlot terminal52) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part52_40 : Segment (row52.fastSlot terminal52) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part52_44 : Segment (row52.fastSlot terminal52) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part52_48 : Segment (row52.fastSlot terminal52) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part52_52 : Segment (row52.fastSlot terminal52) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part52_56 : Segment (row52.fastSlot terminal52) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part52_60 : Segment (row52.fastSlot terminal52) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay52 : row52.run terminal52 = true :=
  row52.run_of_fast_segment (by decide) terminal52 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part52_0 part52_4) (combine part52_8 part52_12)) (combine (combine part52_16 part52_20) (combine part52_24 part52_28))) (combine (combine (combine part52_32 part52_36) (combine part52_40 part52_44)) (combine (combine part52_48 part52_52) (combine part52_56 part52_60))))

end Levine.RankThreeLowCharts
