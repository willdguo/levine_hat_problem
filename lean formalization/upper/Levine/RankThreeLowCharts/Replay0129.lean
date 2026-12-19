import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data09

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal129 (_ : Nat) (_ : List Nat) := false

theorem tags129 : row129.agrees = true := by kernel_check_true

private theorem part129_0 : Segment (row129.fastSlot terminal129) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part129_4 : Segment (row129.fastSlot terminal129) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part129_8 : Segment (row129.fastSlot terminal129) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part129_12 : Segment (row129.fastSlot terminal129) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part129_16 : Segment (row129.fastSlot terminal129) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part129_20 : Segment (row129.fastSlot terminal129) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part129_24 : Segment (row129.fastSlot terminal129) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part129_28 : Segment (row129.fastSlot terminal129) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part129_32 : Segment (row129.fastSlot terminal129) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part129_36 : Segment (row129.fastSlot terminal129) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part129_40 : Segment (row129.fastSlot terminal129) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part129_44 : Segment (row129.fastSlot terminal129) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part129_48 : Segment (row129.fastSlot terminal129) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part129_52 : Segment (row129.fastSlot terminal129) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part129_56 : Segment (row129.fastSlot terminal129) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part129_60 : Segment (row129.fastSlot terminal129) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay129 : row129.run terminal129 = true :=
  row129.run_of_fast_segment (by decide) terminal129 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part129_0 part129_4) (combine part129_8 part129_12)) (combine (combine part129_16 part129_20) (combine part129_24 part129_28))) (combine (combine (combine part129_32 part129_36) (combine part129_40 part129_44)) (combine (combine part129_48 part129_52) (combine part129_56 part129_60))))

end Levine.RankThreeLowCharts
