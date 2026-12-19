import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data23

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal388 (_ : Nat) (_ : List Nat) := false

theorem tags388 : row388.agrees = true := by kernel_check_true

private theorem part388_0 : Segment (row388.fastSlot terminal388) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part388_4 : Segment (row388.fastSlot terminal388) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part388_8 : Segment (row388.fastSlot terminal388) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part388_12 : Segment (row388.fastSlot terminal388) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part388_16 : Segment (row388.fastSlot terminal388) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part388_20 : Segment (row388.fastSlot terminal388) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part388_24 : Segment (row388.fastSlot terminal388) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part388_28 : Segment (row388.fastSlot terminal388) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part388_32 : Segment (row388.fastSlot terminal388) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part388_36 : Segment (row388.fastSlot terminal388) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part388_40 : Segment (row388.fastSlot terminal388) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part388_44 : Segment (row388.fastSlot terminal388) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part388_48 : Segment (row388.fastSlot terminal388) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part388_52 : Segment (row388.fastSlot terminal388) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part388_56 : Segment (row388.fastSlot terminal388) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part388_60 : Segment (row388.fastSlot terminal388) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay388 : row388.run terminal388 = true :=
  row388.run_of_fast_segment (by decide) terminal388 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part388_0 part388_4) (combine part388_8 part388_12)) (combine (combine part388_16 part388_20) (combine part388_24 part388_28))) (combine (combine (combine part388_32 part388_36) (combine part388_40 part388_44)) (combine (combine part388_48 part388_52) (combine part388_56 part388_60))))

end Levine.RankThreeLowCharts
