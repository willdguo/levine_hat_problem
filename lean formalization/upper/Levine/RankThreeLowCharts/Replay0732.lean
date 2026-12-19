import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal732 (_ : Nat) (s : List Nat) := index732.lookupStars (RankThreeLowData.stars 732) s

theorem tags732 : row732.agrees = true := by kernel_check_true

private theorem part732_0 : Segment (row732.fastSlot terminal732) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part732_4 : Segment (row732.fastSlot terminal732) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part732_8 : Segment (row732.fastSlot terminal732) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part732_12 : Segment (row732.fastSlot terminal732) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part732_16 : Segment (row732.fastSlot terminal732) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part732_20 : Segment (row732.fastSlot terminal732) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part732_24 : Segment (row732.fastSlot terminal732) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part732_28 : Segment (row732.fastSlot terminal732) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part732_32 : Segment (row732.fastSlot terminal732) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part732_36 : Segment (row732.fastSlot terminal732) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part732_40 : Segment (row732.fastSlot terminal732) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part732_44 : Segment (row732.fastSlot terminal732) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part732_48 : Segment (row732.fastSlot terminal732) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part732_52 : Segment (row732.fastSlot terminal732) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part732_56 : Segment (row732.fastSlot terminal732) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part732_60 : Segment (row732.fastSlot terminal732) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay732 : row732.run terminal732 = true :=
  row732.run_of_fast_segment (by decide) terminal732 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part732_0 part732_4) (combine part732_8 part732_12)) (combine (combine part732_16 part732_20) (combine part732_24 part732_28))) (combine (combine (combine part732_32 part732_36) (combine part732_40 part732_44)) (combine (combine part732_48 part732_52) (combine part732_56 part732_60))))

end Levine.RankThreeLowCharts
