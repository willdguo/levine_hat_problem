import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data01
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal25 (_ : Nat) (s : List Nat) := index25.lookupStars (RankThreeLowData.stars 25) s

theorem tags25 : row25.agrees = true := by kernel_check_true

private theorem part25_0 : Segment (row25.fastSlot terminal25) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part25_4 : Segment (row25.fastSlot terminal25) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part25_8 : Segment (row25.fastSlot terminal25) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part25_12 : Segment (row25.fastSlot terminal25) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part25_16 : Segment (row25.fastSlot terminal25) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part25_20 : Segment (row25.fastSlot terminal25) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part25_24 : Segment (row25.fastSlot terminal25) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part25_28 : Segment (row25.fastSlot terminal25) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part25_32 : Segment (row25.fastSlot terminal25) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part25_36 : Segment (row25.fastSlot terminal25) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part25_40 : Segment (row25.fastSlot terminal25) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part25_44 : Segment (row25.fastSlot terminal25) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part25_48 : Segment (row25.fastSlot terminal25) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part25_52 : Segment (row25.fastSlot terminal25) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part25_56 : Segment (row25.fastSlot terminal25) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part25_60 : Segment (row25.fastSlot terminal25) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay25 : row25.run terminal25 = true :=
  row25.run_of_fast_segment (by decide) terminal25 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part25_0 part25_4) (combine part25_8 part25_12)) (combine (combine part25_16 part25_20) (combine part25_24 part25_28))) (combine (combine (combine part25_32 part25_36) (combine part25_40 part25_44)) (combine (combine part25_48 part25_52) (combine part25_56 part25_60))))

end Levine.RankThreeLowCharts
