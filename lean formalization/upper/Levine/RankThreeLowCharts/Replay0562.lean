import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data33
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal562 (_ : Nat) (s : List Nat) := index562.lookupStars (RankThreeLowData.stars 562) s

theorem tags562 : row562.agrees = true := by kernel_check_true

private theorem part562_0 : Segment (row562.fastSlot terminal562) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part562_4 : Segment (row562.fastSlot terminal562) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part562_8 : Segment (row562.fastSlot terminal562) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part562_12 : Segment (row562.fastSlot terminal562) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part562_16 : Segment (row562.fastSlot terminal562) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part562_20 : Segment (row562.fastSlot terminal562) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part562_24 : Segment (row562.fastSlot terminal562) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part562_28 : Segment (row562.fastSlot terminal562) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part562_32 : Segment (row562.fastSlot terminal562) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part562_36 : Segment (row562.fastSlot terminal562) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part562_40 : Segment (row562.fastSlot terminal562) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part562_44 : Segment (row562.fastSlot terminal562) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part562_48 : Segment (row562.fastSlot terminal562) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part562_52 : Segment (row562.fastSlot terminal562) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part562_56 : Segment (row562.fastSlot terminal562) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part562_60 : Segment (row562.fastSlot terminal562) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay562 : row562.run terminal562 = true :=
  row562.run_of_fast_segment (by decide) terminal562 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part562_0 part562_4) (combine part562_8 part562_12)) (combine (combine part562_16 part562_20) (combine part562_24 part562_28))) (combine (combine (combine part562_32 part562_36) (combine part562_40 part562_44)) (combine (combine part562_48 part562_52) (combine part562_56 part562_60))))

end Levine.RankThreeLowCharts
