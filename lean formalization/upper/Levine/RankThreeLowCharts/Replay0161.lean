import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal161 (_ : Nat) (s : List Nat) := index161.lookupStars (RankThreeLowData.stars 161) s

theorem tags161 : row161.agrees = true := by kernel_check_true

private theorem part161_0 : Segment (row161.fastSlot terminal161) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part161_4 : Segment (row161.fastSlot terminal161) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part161_8 : Segment (row161.fastSlot terminal161) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part161_12 : Segment (row161.fastSlot terminal161) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part161_16 : Segment (row161.fastSlot terminal161) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part161_20 : Segment (row161.fastSlot terminal161) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part161_24 : Segment (row161.fastSlot terminal161) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part161_28 : Segment (row161.fastSlot terminal161) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part161_32 : Segment (row161.fastSlot terminal161) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part161_36 : Segment (row161.fastSlot terminal161) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part161_40 : Segment (row161.fastSlot terminal161) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part161_44 : Segment (row161.fastSlot terminal161) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part161_48 : Segment (row161.fastSlot terminal161) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part161_52 : Segment (row161.fastSlot terminal161) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part161_56 : Segment (row161.fastSlot terminal161) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part161_60 : Segment (row161.fastSlot terminal161) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay161 : row161.run terminal161 = true :=
  row161.run_of_fast_segment (by decide) terminal161 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part161_0 part161_4) (combine part161_8 part161_12)) (combine (combine part161_16 part161_20) (combine part161_24 part161_28))) (combine (combine (combine part161_32 part161_36) (combine part161_40 part161_44)) (combine (combine part161_48 part161_52) (combine part161_56 part161_60))))

end Levine.RankThreeLowCharts
