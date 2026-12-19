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

def terminal609 (_ : Nat) (s : List Nat) := index609.lookupStars (RankThreeLowData.stars 609) s

theorem tags609 : row609.agrees = true := by kernel_check_true

private theorem part609_0 : Segment (row609.fastSlot terminal609) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part609_4 : Segment (row609.fastSlot terminal609) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part609_8 : Segment (row609.fastSlot terminal609) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part609_12 : Segment (row609.fastSlot terminal609) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part609_16 : Segment (row609.fastSlot terminal609) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part609_20 : Segment (row609.fastSlot terminal609) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part609_24 : Segment (row609.fastSlot terminal609) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part609_28 : Segment (row609.fastSlot terminal609) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part609_32 : Segment (row609.fastSlot terminal609) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part609_36 : Segment (row609.fastSlot terminal609) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part609_40 : Segment (row609.fastSlot terminal609) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part609_44 : Segment (row609.fastSlot terminal609) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part609_48 : Segment (row609.fastSlot terminal609) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part609_52 : Segment (row609.fastSlot terminal609) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part609_56 : Segment (row609.fastSlot terminal609) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part609_60 : Segment (row609.fastSlot terminal609) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay609 : row609.run terminal609 = true :=
  row609.run_of_fast_segment (by decide) terminal609 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part609_0 part609_4) (combine part609_8 part609_12)) (combine (combine part609_16 part609_20) (combine part609_24 part609_28))) (combine (combine (combine part609_32 part609_36) (combine part609_40 part609_44)) (combine (combine part609_48 part609_52) (combine part609_56 part609_60))))

end Levine.RankThreeLowCharts
