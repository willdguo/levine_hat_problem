import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data37
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal664 (_ : Nat) (s : List Nat) := index664.lookupStars (RankThreeLowData.stars 664) s

theorem tags664 : row664.agrees = true := by kernel_check_true

private theorem part664_0 : Segment (row664.fastSlot terminal664) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part664_4 : Segment (row664.fastSlot terminal664) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part664_8 : Segment (row664.fastSlot terminal664) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part664_12 : Segment (row664.fastSlot terminal664) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part664_16 : Segment (row664.fastSlot terminal664) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part664_20 : Segment (row664.fastSlot terminal664) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part664_24 : Segment (row664.fastSlot terminal664) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part664_28 : Segment (row664.fastSlot terminal664) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part664_32 : Segment (row664.fastSlot terminal664) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part664_36 : Segment (row664.fastSlot terminal664) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part664_40 : Segment (row664.fastSlot terminal664) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part664_44 : Segment (row664.fastSlot terminal664) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part664_48 : Segment (row664.fastSlot terminal664) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part664_52 : Segment (row664.fastSlot terminal664) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part664_56 : Segment (row664.fastSlot terminal664) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part664_60 : Segment (row664.fastSlot terminal664) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay664 : row664.run terminal664 = true :=
  row664.run_of_fast_segment (by decide) terminal664 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part664_0 part664_4) (combine part664_8 part664_12)) (combine (combine part664_16 part664_20) (combine part664_24 part664_28))) (combine (combine (combine part664_32 part664_36) (combine part664_40 part664_44)) (combine (combine part664_48 part664_52) (combine part664_56 part664_60))))

end Levine.RankThreeLowCharts
