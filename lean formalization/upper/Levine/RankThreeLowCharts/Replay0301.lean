import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal301 (_ : Nat) (s : List Nat) := index301.lookupStars (RankThreeLowData.stars 301) s

theorem tags301 : row301.agrees = true := by kernel_check_true

private theorem part301_0 : Segment (row301.fastSlot terminal301) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part301_4 : Segment (row301.fastSlot terminal301) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part301_8 : Segment (row301.fastSlot terminal301) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part301_12 : Segment (row301.fastSlot terminal301) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part301_16 : Segment (row301.fastSlot terminal301) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part301_20 : Segment (row301.fastSlot terminal301) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part301_24 : Segment (row301.fastSlot terminal301) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part301_28 : Segment (row301.fastSlot terminal301) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part301_32 : Segment (row301.fastSlot terminal301) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part301_36 : Segment (row301.fastSlot terminal301) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part301_40 : Segment (row301.fastSlot terminal301) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part301_44 : Segment (row301.fastSlot terminal301) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part301_48 : Segment (row301.fastSlot terminal301) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part301_52 : Segment (row301.fastSlot terminal301) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part301_56 : Segment (row301.fastSlot terminal301) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part301_60 : Segment (row301.fastSlot terminal301) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay301 : row301.run terminal301 = true :=
  row301.run_of_fast_segment (by decide) terminal301 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part301_0 part301_4) (combine part301_8 part301_12)) (combine (combine part301_16 part301_20) (combine part301_24 part301_28))) (combine (combine (combine part301_32 part301_36) (combine part301_40 part301_44)) (combine (combine part301_48 part301_52) (combine part301_56 part301_60))))

end Levine.RankThreeLowCharts
