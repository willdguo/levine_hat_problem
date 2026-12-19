import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal152 (_ : Nat) (_ : List Nat) := false

theorem tags152 : row152.agrees = true := by kernel_check_true

private theorem part152_0 : Segment (row152.fastSlot terminal152) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part152_4 : Segment (row152.fastSlot terminal152) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part152_8 : Segment (row152.fastSlot terminal152) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part152_12 : Segment (row152.fastSlot terminal152) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part152_16 : Segment (row152.fastSlot terminal152) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part152_20 : Segment (row152.fastSlot terminal152) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part152_24 : Segment (row152.fastSlot terminal152) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part152_28 : Segment (row152.fastSlot terminal152) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part152_32 : Segment (row152.fastSlot terminal152) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part152_36 : Segment (row152.fastSlot terminal152) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part152_40 : Segment (row152.fastSlot terminal152) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part152_44 : Segment (row152.fastSlot terminal152) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part152_48 : Segment (row152.fastSlot terminal152) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part152_52 : Segment (row152.fastSlot terminal152) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part152_56 : Segment (row152.fastSlot terminal152) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part152_60 : Segment (row152.fastSlot terminal152) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay152 : row152.run terminal152 = true :=
  row152.run_of_fast_segment (by decide) terminal152 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part152_0 part152_4) (combine part152_8 part152_12)) (combine (combine part152_16 part152_20) (combine part152_24 part152_28))) (combine (combine (combine part152_32 part152_36) (combine part152_40 part152_44)) (combine (combine part152_48 part152_52) (combine part152_56 part152_60))))

end Levine.RankThreeLowCharts
