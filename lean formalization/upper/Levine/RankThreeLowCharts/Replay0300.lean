import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data17
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal300 (_ : Nat) (s : List Nat) := index300.lookupStars (RankThreeLowData.stars 300) s

theorem tags300 : row300.agrees = true := by kernel_check_true

private theorem part300_0 : Segment (row300.fastSlot terminal300) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part300_4 : Segment (row300.fastSlot terminal300) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part300_8 : Segment (row300.fastSlot terminal300) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part300_12 : Segment (row300.fastSlot terminal300) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part300_16 : Segment (row300.fastSlot terminal300) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part300_20 : Segment (row300.fastSlot terminal300) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part300_24 : Segment (row300.fastSlot terminal300) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part300_28 : Segment (row300.fastSlot terminal300) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part300_32 : Segment (row300.fastSlot terminal300) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part300_36 : Segment (row300.fastSlot terminal300) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part300_40 : Segment (row300.fastSlot terminal300) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part300_44 : Segment (row300.fastSlot terminal300) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part300_48 : Segment (row300.fastSlot terminal300) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part300_52 : Segment (row300.fastSlot terminal300) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part300_56 : Segment (row300.fastSlot terminal300) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part300_60 : Segment (row300.fastSlot terminal300) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay300 : row300.run terminal300 = true :=
  row300.run_of_fast_segment (by decide) terminal300 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part300_0 part300_4) (combine part300_8 part300_12)) (combine (combine part300_16 part300_20) (combine part300_24 part300_28))) (combine (combine (combine part300_32 part300_36) (combine part300_40 part300_44)) (combine (combine part300_48 part300_52) (combine part300_56 part300_60))))

end Levine.RankThreeLowCharts
