import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data04

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal66 (_ : Nat) (_ : List Nat) := false

theorem tags66 : row66.agrees = true := by kernel_check_true

private theorem part66_0 : Segment (row66.fastSlot terminal66) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part66_4 : Segment (row66.fastSlot terminal66) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part66_8 : Segment (row66.fastSlot terminal66) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part66_12 : Segment (row66.fastSlot terminal66) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part66_16 : Segment (row66.fastSlot terminal66) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part66_20 : Segment (row66.fastSlot terminal66) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part66_24 : Segment (row66.fastSlot terminal66) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part66_28 : Segment (row66.fastSlot terminal66) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part66_32 : Segment (row66.fastSlot terminal66) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part66_36 : Segment (row66.fastSlot terminal66) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part66_40 : Segment (row66.fastSlot terminal66) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part66_44 : Segment (row66.fastSlot terminal66) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part66_48 : Segment (row66.fastSlot terminal66) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part66_52 : Segment (row66.fastSlot terminal66) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part66_56 : Segment (row66.fastSlot terminal66) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part66_60 : Segment (row66.fastSlot terminal66) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay66 : row66.run terminal66 = true :=
  row66.run_of_fast_segment (by decide) terminal66 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part66_0 part66_4) (combine part66_8 part66_12)) (combine (combine part66_16 part66_20) (combine part66_24 part66_28))) (combine (combine (combine part66_32 part66_36) (combine part66_40 part66_44)) (combine (combine part66_48 part66_52) (combine part66_56 part66_60))))

end Levine.RankThreeLowCharts
