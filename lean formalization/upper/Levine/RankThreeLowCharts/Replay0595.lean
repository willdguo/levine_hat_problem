import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data34

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal595 (_ : Nat) (_ : List Nat) := false

theorem tags595 : row595.agrees = true := by kernel_check_true

private theorem part595_0 : Segment (row595.fastSlot terminal595) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part595_4 : Segment (row595.fastSlot terminal595) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part595_8 : Segment (row595.fastSlot terminal595) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part595_12 : Segment (row595.fastSlot terminal595) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part595_16 : Segment (row595.fastSlot terminal595) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part595_20 : Segment (row595.fastSlot terminal595) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part595_24 : Segment (row595.fastSlot terminal595) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part595_28 : Segment (row595.fastSlot terminal595) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part595_32 : Segment (row595.fastSlot terminal595) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part595_36 : Segment (row595.fastSlot terminal595) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part595_40 : Segment (row595.fastSlot terminal595) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part595_44 : Segment (row595.fastSlot terminal595) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part595_48 : Segment (row595.fastSlot terminal595) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part595_52 : Segment (row595.fastSlot terminal595) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part595_56 : Segment (row595.fastSlot terminal595) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part595_60 : Segment (row595.fastSlot terminal595) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay595 : row595.run terminal595 = true :=
  row595.run_of_fast_segment (by decide) terminal595 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part595_0 part595_4) (combine part595_8 part595_12)) (combine (combine part595_16 part595_20) (combine part595_24 part595_28))) (combine (combine (combine part595_32 part595_36) (combine part595_40 part595_44)) (combine (combine part595_48 part595_52) (combine part595_56 part595_60))))

end Levine.RankThreeLowCharts
