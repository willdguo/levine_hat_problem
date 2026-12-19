import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal248 (_ : Nat) (_ : List Nat) := false

theorem tags248 : row248.agrees = true := by kernel_check_true

private theorem part248_0 : Segment (row248.fastSlot terminal248) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part248_4 : Segment (row248.fastSlot terminal248) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part248_8 : Segment (row248.fastSlot terminal248) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part248_12 : Segment (row248.fastSlot terminal248) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part248_16 : Segment (row248.fastSlot terminal248) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part248_20 : Segment (row248.fastSlot terminal248) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part248_24 : Segment (row248.fastSlot terminal248) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part248_28 : Segment (row248.fastSlot terminal248) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part248_32 : Segment (row248.fastSlot terminal248) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part248_36 : Segment (row248.fastSlot terminal248) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part248_40 : Segment (row248.fastSlot terminal248) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part248_44 : Segment (row248.fastSlot terminal248) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part248_48 : Segment (row248.fastSlot terminal248) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part248_52 : Segment (row248.fastSlot terminal248) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part248_56 : Segment (row248.fastSlot terminal248) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part248_60 : Segment (row248.fastSlot terminal248) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay248 : row248.run terminal248 = true :=
  row248.run_of_fast_segment (by decide) terminal248 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part248_0 part248_4) (combine part248_8 part248_12)) (combine (combine part248_16 part248_20) (combine part248_24 part248_28))) (combine (combine (combine part248_32 part248_36) (combine part248_40 part248_44)) (combine (combine part248_48 part248_52) (combine part248_56 part248_60))))

end Levine.RankThreeLowCharts
