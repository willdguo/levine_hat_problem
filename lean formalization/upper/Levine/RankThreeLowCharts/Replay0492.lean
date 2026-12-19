import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal492 (_ : Nat) (s : List Nat) := index492.lookupStars (RankThreeLowData.stars 492) s

theorem tags492 : row492.agrees = true := by kernel_check_true

private theorem part492_0 : Segment (row492.fastSlot terminal492) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part492_4 : Segment (row492.fastSlot terminal492) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part492_8 : Segment (row492.fastSlot terminal492) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part492_12 : Segment (row492.fastSlot terminal492) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part492_16 : Segment (row492.fastSlot terminal492) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part492_20 : Segment (row492.fastSlot terminal492) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part492_24 : Segment (row492.fastSlot terminal492) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part492_28 : Segment (row492.fastSlot terminal492) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part492_32 : Segment (row492.fastSlot terminal492) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part492_36 : Segment (row492.fastSlot terminal492) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part492_40 : Segment (row492.fastSlot terminal492) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part492_44 : Segment (row492.fastSlot terminal492) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part492_48 : Segment (row492.fastSlot terminal492) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part492_52 : Segment (row492.fastSlot terminal492) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part492_56 : Segment (row492.fastSlot terminal492) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part492_60 : Segment (row492.fastSlot terminal492) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay492 : row492.run terminal492 = true :=
  row492.run_of_fast_segment (by decide) terminal492 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part492_0 part492_4) (combine part492_8 part492_12)) (combine (combine part492_16 part492_20) (combine part492_24 part492_28))) (combine (combine (combine part492_32 part492_36) (combine part492_40 part492_44)) (combine (combine part492_48 part492_52) (combine part492_56 part492_60))))

end Levine.RankThreeLowCharts
