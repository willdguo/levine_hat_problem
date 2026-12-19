import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal162 (_ : Nat) (_ : List Nat) := false

theorem tags162 : row162.agrees = true := by kernel_check_true

private theorem part162_0 : Segment (row162.fastSlot terminal162) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part162_4 : Segment (row162.fastSlot terminal162) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part162_8 : Segment (row162.fastSlot terminal162) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part162_12 : Segment (row162.fastSlot terminal162) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part162_16 : Segment (row162.fastSlot terminal162) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part162_20 : Segment (row162.fastSlot terminal162) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part162_24 : Segment (row162.fastSlot terminal162) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part162_28 : Segment (row162.fastSlot terminal162) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part162_32 : Segment (row162.fastSlot terminal162) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part162_36 : Segment (row162.fastSlot terminal162) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part162_40 : Segment (row162.fastSlot terminal162) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part162_44 : Segment (row162.fastSlot terminal162) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part162_48 : Segment (row162.fastSlot terminal162) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part162_52 : Segment (row162.fastSlot terminal162) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part162_56 : Segment (row162.fastSlot terminal162) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part162_60 : Segment (row162.fastSlot terminal162) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay162 : row162.run terminal162 = true :=
  row162.run_of_fast_segment (by decide) terminal162 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part162_0 part162_4) (combine part162_8 part162_12)) (combine (combine part162_16 part162_20) (combine part162_24 part162_28))) (combine (combine (combine part162_32 part162_36) (combine part162_40 part162_44)) (combine (combine part162_48 part162_52) (combine part162_56 part162_60))))

end Levine.RankThreeLowCharts
