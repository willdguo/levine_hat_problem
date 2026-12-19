import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data32
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal550 (_ : Nat) (s : List Nat) := index550.lookupStars (RankThreeLowData.stars 550) s

theorem tags550 : row550.agrees = true := by kernel_check_true

private theorem part550_0 : Segment (row550.fastSlot terminal550) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part550_4 : Segment (row550.fastSlot terminal550) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part550_8 : Segment (row550.fastSlot terminal550) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part550_12 : Segment (row550.fastSlot terminal550) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part550_16 : Segment (row550.fastSlot terminal550) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part550_20 : Segment (row550.fastSlot terminal550) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part550_24 : Segment (row550.fastSlot terminal550) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part550_28 : Segment (row550.fastSlot terminal550) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part550_32 : Segment (row550.fastSlot terminal550) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part550_36 : Segment (row550.fastSlot terminal550) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part550_40 : Segment (row550.fastSlot terminal550) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part550_44 : Segment (row550.fastSlot terminal550) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part550_48 : Segment (row550.fastSlot terminal550) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part550_52 : Segment (row550.fastSlot terminal550) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part550_56 : Segment (row550.fastSlot terminal550) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part550_60 : Segment (row550.fastSlot terminal550) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay550 : row550.run terminal550 = true :=
  row550.run_of_fast_segment (by decide) terminal550 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part550_0 part550_4) (combine part550_8 part550_12)) (combine (combine part550_16 part550_20) (combine part550_24 part550_28))) (combine (combine (combine part550_32 part550_36) (combine part550_40 part550_44)) (combine (combine part550_48 part550_52) (combine part550_56 part550_60))))

end Levine.RankThreeLowCharts
