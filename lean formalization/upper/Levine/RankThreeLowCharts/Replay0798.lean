import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data40

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal798 (_ : Nat) (_ : List Nat) := false

theorem tags798 : row798.agrees = true := by kernel_check_true

private theorem part798_0 : Segment (row798.fastSlot terminal798) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part798_4 : Segment (row798.fastSlot terminal798) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part798_8 : Segment (row798.fastSlot terminal798) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part798_12 : Segment (row798.fastSlot terminal798) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part798_16 : Segment (row798.fastSlot terminal798) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part798_20 : Segment (row798.fastSlot terminal798) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part798_24 : Segment (row798.fastSlot terminal798) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part798_28 : Segment (row798.fastSlot terminal798) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part798_32 : Segment (row798.fastSlot terminal798) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part798_36 : Segment (row798.fastSlot terminal798) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part798_40 : Segment (row798.fastSlot terminal798) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part798_44 : Segment (row798.fastSlot terminal798) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part798_48 : Segment (row798.fastSlot terminal798) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part798_52 : Segment (row798.fastSlot terminal798) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part798_56 : Segment (row798.fastSlot terminal798) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part798_60 : Segment (row798.fastSlot terminal798) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay798 : row798.run terminal798 = true :=
  row798.run_of_fast_segment (by decide) terminal798 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part798_0 part798_4) (combine part798_8 part798_12)) (combine (combine part798_16 part798_20) (combine part798_24 part798_28))) (combine (combine (combine part798_32 part798_36) (combine part798_40 part798_44)) (combine (combine part798_48 part798_52) (combine part798_56 part798_60))))

end Levine.RankThreeLowCharts
