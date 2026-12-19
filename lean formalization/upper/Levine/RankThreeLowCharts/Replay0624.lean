import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal624 (_ : Nat) (s : List Nat) := index624.lookupStars (RankThreeLowData.stars 624) s

theorem tags624 : row624.agrees = true := by kernel_check_true

private theorem part624_0 : Segment (row624.fastSlot terminal624) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part624_4 : Segment (row624.fastSlot terminal624) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part624_8 : Segment (row624.fastSlot terminal624) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part624_12 : Segment (row624.fastSlot terminal624) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part624_16 : Segment (row624.fastSlot terminal624) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part624_20 : Segment (row624.fastSlot terminal624) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part624_24 : Segment (row624.fastSlot terminal624) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part624_28 : Segment (row624.fastSlot terminal624) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part624_32 : Segment (row624.fastSlot terminal624) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part624_36 : Segment (row624.fastSlot terminal624) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part624_40 : Segment (row624.fastSlot terminal624) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part624_44 : Segment (row624.fastSlot terminal624) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part624_48 : Segment (row624.fastSlot terminal624) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part624_52 : Segment (row624.fastSlot terminal624) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part624_56 : Segment (row624.fastSlot terminal624) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part624_60 : Segment (row624.fastSlot terminal624) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay624 : row624.run terminal624 = true :=
  row624.run_of_fast_segment (by decide) terminal624 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part624_0 part624_4) (combine part624_8 part624_12)) (combine (combine part624_16 part624_20) (combine part624_24 part624_28))) (combine (combine (combine part624_32 part624_36) (combine part624_40 part624_44)) (combine (combine part624_48 part624_52) (combine part624_56 part624_60))))

end Levine.RankThreeLowCharts
