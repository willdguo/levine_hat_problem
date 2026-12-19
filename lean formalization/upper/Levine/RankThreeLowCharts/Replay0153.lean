import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal153 (_ : Nat) (_ : List Nat) := false

theorem tags153 : row153.agrees = true := by kernel_check_true

private theorem part153_0 : Segment (row153.fastSlot terminal153) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part153_4 : Segment (row153.fastSlot terminal153) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part153_8 : Segment (row153.fastSlot terminal153) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part153_12 : Segment (row153.fastSlot terminal153) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part153_16 : Segment (row153.fastSlot terminal153) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part153_20 : Segment (row153.fastSlot terminal153) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part153_24 : Segment (row153.fastSlot terminal153) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part153_28 : Segment (row153.fastSlot terminal153) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part153_32 : Segment (row153.fastSlot terminal153) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part153_36 : Segment (row153.fastSlot terminal153) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part153_40 : Segment (row153.fastSlot terminal153) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part153_44 : Segment (row153.fastSlot terminal153) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part153_48 : Segment (row153.fastSlot terminal153) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part153_52 : Segment (row153.fastSlot terminal153) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part153_56 : Segment (row153.fastSlot terminal153) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part153_60 : Segment (row153.fastSlot terminal153) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay153 : row153.run terminal153 = true :=
  row153.run_of_fast_segment (by decide) terminal153 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part153_0 part153_4) (combine part153_8 part153_12)) (combine (combine part153_16 part153_20) (combine part153_24 part153_28))) (combine (combine (combine part153_32 part153_36) (combine part153_40 part153_44)) (combine (combine part153_48 part153_52) (combine part153_56 part153_60))))

end Levine.RankThreeLowCharts
