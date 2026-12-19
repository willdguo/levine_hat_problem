import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal796 (_ : Nat) (s : List Nat) := index796.lookupStars (RankThreeLowData.stars 796) s

theorem tags796 : row796.agrees = true := by kernel_check_true

private theorem part796_0 : Segment (row796.fastSlot terminal796) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part796_4 : Segment (row796.fastSlot terminal796) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part796_8 : Segment (row796.fastSlot terminal796) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part796_12 : Segment (row796.fastSlot terminal796) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part796_16 : Segment (row796.fastSlot terminal796) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part796_20 : Segment (row796.fastSlot terminal796) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part796_24 : Segment (row796.fastSlot terminal796) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part796_28 : Segment (row796.fastSlot terminal796) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part796_32 : Segment (row796.fastSlot terminal796) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part796_36 : Segment (row796.fastSlot terminal796) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part796_40 : Segment (row796.fastSlot terminal796) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part796_44 : Segment (row796.fastSlot terminal796) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part796_48 : Segment (row796.fastSlot terminal796) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part796_52 : Segment (row796.fastSlot terminal796) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part796_56 : Segment (row796.fastSlot terminal796) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part796_60 : Segment (row796.fastSlot terminal796) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay796 : row796.run terminal796 = true :=
  row796.run_of_fast_segment (by decide) terminal796 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part796_0 part796_4) (combine part796_8 part796_12)) (combine (combine part796_16 part796_20) (combine part796_24 part796_28))) (combine (combine (combine part796_32 part796_36) (combine part796_40 part796_44)) (combine (combine part796_48 part796_52) (combine part796_56 part796_60))))

end Levine.RankThreeLowCharts
