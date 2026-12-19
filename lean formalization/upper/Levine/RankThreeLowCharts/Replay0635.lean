import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data36

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal635 (_ : Nat) (_ : List Nat) := false

theorem tags635 : row635.agrees = true := by kernel_check_true

private theorem part635_0 : Segment (row635.fastSlot terminal635) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part635_4 : Segment (row635.fastSlot terminal635) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part635_8 : Segment (row635.fastSlot terminal635) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part635_12 : Segment (row635.fastSlot terminal635) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part635_16 : Segment (row635.fastSlot terminal635) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part635_20 : Segment (row635.fastSlot terminal635) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part635_24 : Segment (row635.fastSlot terminal635) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part635_28 : Segment (row635.fastSlot terminal635) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part635_32 : Segment (row635.fastSlot terminal635) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part635_36 : Segment (row635.fastSlot terminal635) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part635_40 : Segment (row635.fastSlot terminal635) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part635_44 : Segment (row635.fastSlot terminal635) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part635_48 : Segment (row635.fastSlot terminal635) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part635_52 : Segment (row635.fastSlot terminal635) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part635_56 : Segment (row635.fastSlot terminal635) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part635_60 : Segment (row635.fastSlot terminal635) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay635 : row635.run terminal635 = true :=
  row635.run_of_fast_segment (by decide) terminal635 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part635_0 part635_4) (combine part635_8 part635_12)) (combine (combine part635_16 part635_20) (combine part635_24 part635_28))) (combine (combine (combine part635_32 part635_36) (combine part635_40 part635_44)) (combine (combine part635_48 part635_52) (combine part635_56 part635_60))))

end Levine.RankThreeLowCharts
