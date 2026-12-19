import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data26
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal450 (_ : Nat) (s : List Nat) := index450.lookupStars (RankThreeLowData.stars 450) s

theorem tags450 : row450.agrees = true := by kernel_check_true

private theorem part450_0 : Segment (row450.fastSlot terminal450) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part450_4 : Segment (row450.fastSlot terminal450) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part450_8 : Segment (row450.fastSlot terminal450) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part450_12 : Segment (row450.fastSlot terminal450) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part450_16 : Segment (row450.fastSlot terminal450) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part450_20 : Segment (row450.fastSlot terminal450) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part450_24 : Segment (row450.fastSlot terminal450) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part450_28 : Segment (row450.fastSlot terminal450) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part450_32 : Segment (row450.fastSlot terminal450) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part450_36 : Segment (row450.fastSlot terminal450) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part450_40 : Segment (row450.fastSlot terminal450) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part450_44 : Segment (row450.fastSlot terminal450) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part450_48 : Segment (row450.fastSlot terminal450) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part450_52 : Segment (row450.fastSlot terminal450) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part450_56 : Segment (row450.fastSlot terminal450) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part450_60 : Segment (row450.fastSlot terminal450) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay450 : row450.run terminal450 = true :=
  row450.run_of_fast_segment (by decide) terminal450 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part450_0 part450_4) (combine part450_8 part450_12)) (combine (combine part450_16 part450_20) (combine part450_24 part450_28))) (combine (combine (combine part450_32 part450_36) (combine part450_40 part450_44)) (combine (combine part450_48 part450_52) (combine part450_56 part450_60))))

end Levine.RankThreeLowCharts
