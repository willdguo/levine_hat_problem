import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal27 (_ : Nat) (_ : List Nat) := false

theorem tags27 : row27.agrees = true := by kernel_check_true

private theorem part27_0 : Segment (row27.fastSlot terminal27) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part27_4 : Segment (row27.fastSlot terminal27) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part27_8 : Segment (row27.fastSlot terminal27) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part27_12 : Segment (row27.fastSlot terminal27) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part27_16 : Segment (row27.fastSlot terminal27) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part27_20 : Segment (row27.fastSlot terminal27) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part27_24 : Segment (row27.fastSlot terminal27) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part27_28 : Segment (row27.fastSlot terminal27) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part27_32 : Segment (row27.fastSlot terminal27) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part27_36 : Segment (row27.fastSlot terminal27) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part27_40 : Segment (row27.fastSlot terminal27) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part27_44 : Segment (row27.fastSlot terminal27) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part27_48 : Segment (row27.fastSlot terminal27) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part27_52 : Segment (row27.fastSlot terminal27) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part27_56 : Segment (row27.fastSlot terminal27) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part27_60 : Segment (row27.fastSlot terminal27) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay27 : row27.run terminal27 = true :=
  row27.run_of_fast_segment (by decide) terminal27 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part27_0 part27_4) (combine part27_8 part27_12)) (combine (combine part27_16 part27_20) (combine part27_24 part27_28))) (combine (combine (combine part27_32 part27_36) (combine part27_40 part27_44)) (combine (combine part27_48 part27_52) (combine part27_56 part27_60))))

end Levine.RankThreeLowCharts
