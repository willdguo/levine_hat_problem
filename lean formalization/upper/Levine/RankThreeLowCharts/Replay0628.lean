import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data35

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal628 (_ : Nat) (_ : List Nat) := false

theorem tags628 : row628.agrees = true := by kernel_check_true

private theorem part628_0 : Segment (row628.fastSlot terminal628) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part628_4 : Segment (row628.fastSlot terminal628) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part628_8 : Segment (row628.fastSlot terminal628) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part628_12 : Segment (row628.fastSlot terminal628) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part628_16 : Segment (row628.fastSlot terminal628) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part628_20 : Segment (row628.fastSlot terminal628) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part628_24 : Segment (row628.fastSlot terminal628) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part628_28 : Segment (row628.fastSlot terminal628) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part628_32 : Segment (row628.fastSlot terminal628) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part628_36 : Segment (row628.fastSlot terminal628) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part628_40 : Segment (row628.fastSlot terminal628) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part628_44 : Segment (row628.fastSlot terminal628) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part628_48 : Segment (row628.fastSlot terminal628) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part628_52 : Segment (row628.fastSlot terminal628) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part628_56 : Segment (row628.fastSlot terminal628) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part628_60 : Segment (row628.fastSlot terminal628) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay628 : row628.run terminal628 = true :=
  row628.run_of_fast_segment (by decide) terminal628 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part628_0 part628_4) (combine part628_8 part628_12)) (combine (combine part628_16 part628_20) (combine part628_24 part628_28))) (combine (combine (combine part628_32 part628_36) (combine part628_40 part628_44)) (combine (combine part628_48 part628_52) (combine part628_56 part628_60))))

end Levine.RankThreeLowCharts
