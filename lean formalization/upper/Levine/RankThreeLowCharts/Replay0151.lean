import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data10

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal151 (_ : Nat) (_ : List Nat) := false

theorem tags151 : row151.agrees = true := by kernel_check_true

private theorem part151_0 : Segment (row151.fastSlot terminal151) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part151_4 : Segment (row151.fastSlot terminal151) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part151_8 : Segment (row151.fastSlot terminal151) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part151_12 : Segment (row151.fastSlot terminal151) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part151_16 : Segment (row151.fastSlot terminal151) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part151_20 : Segment (row151.fastSlot terminal151) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part151_24 : Segment (row151.fastSlot terminal151) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part151_28 : Segment (row151.fastSlot terminal151) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part151_32 : Segment (row151.fastSlot terminal151) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part151_36 : Segment (row151.fastSlot terminal151) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part151_40 : Segment (row151.fastSlot terminal151) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part151_44 : Segment (row151.fastSlot terminal151) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part151_48 : Segment (row151.fastSlot terminal151) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part151_52 : Segment (row151.fastSlot terminal151) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part151_56 : Segment (row151.fastSlot terminal151) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part151_60 : Segment (row151.fastSlot terminal151) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay151 : row151.run terminal151 = true :=
  row151.run_of_fast_segment (by decide) terminal151 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part151_0 part151_4) (combine part151_8 part151_12)) (combine (combine part151_16 part151_20) (combine part151_24 part151_28))) (combine (combine (combine part151_32 part151_36) (combine part151_40 part151_44)) (combine (combine part151_48 part151_52) (combine part151_56 part151_60))))

end Levine.RankThreeLowCharts
