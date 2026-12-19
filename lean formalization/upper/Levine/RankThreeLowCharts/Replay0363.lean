import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data21

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal363 (_ : Nat) (_ : List Nat) := false

theorem tags363 : row363.agrees = true := by kernel_check_true

private theorem part363_0 : Segment (row363.fastSlot terminal363) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part363_4 : Segment (row363.fastSlot terminal363) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part363_8 : Segment (row363.fastSlot terminal363) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part363_12 : Segment (row363.fastSlot terminal363) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part363_16 : Segment (row363.fastSlot terminal363) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part363_20 : Segment (row363.fastSlot terminal363) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part363_24 : Segment (row363.fastSlot terminal363) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part363_28 : Segment (row363.fastSlot terminal363) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part363_32 : Segment (row363.fastSlot terminal363) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part363_36 : Segment (row363.fastSlot terminal363) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part363_40 : Segment (row363.fastSlot terminal363) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part363_44 : Segment (row363.fastSlot terminal363) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part363_48 : Segment (row363.fastSlot terminal363) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part363_52 : Segment (row363.fastSlot terminal363) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part363_56 : Segment (row363.fastSlot terminal363) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part363_60 : Segment (row363.fastSlot terminal363) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay363 : row363.run terminal363 = true :=
  row363.run_of_fast_segment (by decide) terminal363 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part363_0 part363_4) (combine part363_8 part363_12)) (combine (combine part363_16 part363_20) (combine part363_24 part363_28))) (combine (combine (combine part363_32 part363_36) (combine part363_40 part363_44)) (combine (combine part363_48 part363_52) (combine part363_56 part363_60))))

end Levine.RankThreeLowCharts
