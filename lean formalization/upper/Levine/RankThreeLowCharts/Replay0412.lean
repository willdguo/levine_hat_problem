import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal412 (_ : Nat) (_ : List Nat) := false

theorem tags412 : row412.agrees = true := by kernel_check_true

private theorem part412_0 : Segment (row412.fastSlot terminal412) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part412_4 : Segment (row412.fastSlot terminal412) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part412_8 : Segment (row412.fastSlot terminal412) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part412_12 : Segment (row412.fastSlot terminal412) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part412_16 : Segment (row412.fastSlot terminal412) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part412_20 : Segment (row412.fastSlot terminal412) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part412_24 : Segment (row412.fastSlot terminal412) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part412_28 : Segment (row412.fastSlot terminal412) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part412_32 : Segment (row412.fastSlot terminal412) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part412_36 : Segment (row412.fastSlot terminal412) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part412_40 : Segment (row412.fastSlot terminal412) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part412_44 : Segment (row412.fastSlot terminal412) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part412_48 : Segment (row412.fastSlot terminal412) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part412_52 : Segment (row412.fastSlot terminal412) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part412_56 : Segment (row412.fastSlot terminal412) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part412_60 : Segment (row412.fastSlot terminal412) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay412 : row412.run terminal412 = true :=
  row412.run_of_fast_segment (by decide) terminal412 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part412_0 part412_4) (combine part412_8 part412_12)) (combine (combine part412_16 part412_20) (combine part412_24 part412_28))) (combine (combine (combine part412_32 part412_36) (combine part412_40 part412_44)) (combine (combine part412_48 part412_52) (combine part412_56 part412_60))))

end Levine.RankThreeLowCharts
