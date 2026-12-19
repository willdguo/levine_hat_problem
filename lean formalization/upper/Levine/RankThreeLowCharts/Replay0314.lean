import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data18

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal314 (_ : Nat) (_ : List Nat) := false

theorem tags314 : row314.agrees = true := by kernel_check_true

private theorem part314_0 : Segment (row314.fastSlot terminal314) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part314_4 : Segment (row314.fastSlot terminal314) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part314_8 : Segment (row314.fastSlot terminal314) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part314_12 : Segment (row314.fastSlot terminal314) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part314_16 : Segment (row314.fastSlot terminal314) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part314_20 : Segment (row314.fastSlot terminal314) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part314_24 : Segment (row314.fastSlot terminal314) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part314_28 : Segment (row314.fastSlot terminal314) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part314_32 : Segment (row314.fastSlot terminal314) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part314_36 : Segment (row314.fastSlot terminal314) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part314_40 : Segment (row314.fastSlot terminal314) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part314_44 : Segment (row314.fastSlot terminal314) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part314_48 : Segment (row314.fastSlot terminal314) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part314_52 : Segment (row314.fastSlot terminal314) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part314_56 : Segment (row314.fastSlot terminal314) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part314_60 : Segment (row314.fastSlot terminal314) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay314 : row314.run terminal314 = true :=
  row314.run_of_fast_segment (by decide) terminal314 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part314_0 part314_4) (combine part314_8 part314_12)) (combine (combine part314_16 part314_20) (combine part314_24 part314_28))) (combine (combine (combine part314_32 part314_36) (combine part314_40 part314_44)) (combine (combine part314_48 part314_52) (combine part314_56 part314_60))))

end Levine.RankThreeLowCharts
