import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data14
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal260 (_ : Nat) (s : List Nat) := index260.lookupStars (RankThreeLowData.stars 260) s

theorem tags260 : row260.agrees = true := by kernel_check_true

private theorem part260_0 : Segment (row260.fastSlot terminal260) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part260_4 : Segment (row260.fastSlot terminal260) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part260_8 : Segment (row260.fastSlot terminal260) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part260_12 : Segment (row260.fastSlot terminal260) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part260_16 : Segment (row260.fastSlot terminal260) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part260_20 : Segment (row260.fastSlot terminal260) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part260_24 : Segment (row260.fastSlot terminal260) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part260_28 : Segment (row260.fastSlot terminal260) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part260_32 : Segment (row260.fastSlot terminal260) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part260_36 : Segment (row260.fastSlot terminal260) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part260_40 : Segment (row260.fastSlot terminal260) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part260_44 : Segment (row260.fastSlot terminal260) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part260_48 : Segment (row260.fastSlot terminal260) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part260_52 : Segment (row260.fastSlot terminal260) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part260_56 : Segment (row260.fastSlot terminal260) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part260_60 : Segment (row260.fastSlot terminal260) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay260 : row260.run terminal260 = true :=
  row260.run_of_fast_segment (by decide) terminal260 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part260_0 part260_4) (combine part260_8 part260_12)) (combine (combine part260_16 part260_20) (combine part260_24 part260_28))) (combine (combine (combine part260_32 part260_36) (combine part260_40 part260_44)) (combine (combine part260_48 part260_52) (combine part260_56 part260_60))))

end Levine.RankThreeLowCharts
