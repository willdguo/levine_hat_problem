import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal263 (_ : Nat) (s : List Nat) := index263.lookupStars (RankThreeLowData.stars 263) s

theorem tags263 : row263.agrees = true := by kernel_check_true

private theorem part263_0 : Segment (row263.fastSlot terminal263) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part263_4 : Segment (row263.fastSlot terminal263) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part263_8 : Segment (row263.fastSlot terminal263) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part263_12 : Segment (row263.fastSlot terminal263) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part263_16 : Segment (row263.fastSlot terminal263) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part263_20 : Segment (row263.fastSlot terminal263) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part263_24 : Segment (row263.fastSlot terminal263) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part263_28 : Segment (row263.fastSlot terminal263) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part263_32 : Segment (row263.fastSlot terminal263) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part263_36 : Segment (row263.fastSlot terminal263) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part263_40 : Segment (row263.fastSlot terminal263) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part263_44 : Segment (row263.fastSlot terminal263) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part263_48 : Segment (row263.fastSlot terminal263) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part263_52 : Segment (row263.fastSlot terminal263) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part263_56 : Segment (row263.fastSlot terminal263) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part263_60 : Segment (row263.fastSlot terminal263) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay263 : row263.run terminal263 = true :=
  row263.run_of_fast_segment (by decide) terminal263 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part263_0 part263_4) (combine part263_8 part263_12)) (combine (combine part263_16 part263_20) (combine part263_24 part263_28))) (combine (combine (combine part263_32 part263_36) (combine part263_40 part263_44)) (combine (combine part263_48 part263_52) (combine part263_56 part263_60))))

end Levine.RankThreeLowCharts
