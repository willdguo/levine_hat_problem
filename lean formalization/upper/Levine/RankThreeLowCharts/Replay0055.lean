import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data03
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal55 (_ : Nat) (s : List Nat) := index55.lookupStars (RankThreeLowData.stars 55) s

theorem tags55 : row55.agrees = true := by kernel_check_true

private theorem part55_0 : Segment (row55.fastSlot terminal55) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part55_4 : Segment (row55.fastSlot terminal55) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part55_8 : Segment (row55.fastSlot terminal55) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part55_12 : Segment (row55.fastSlot terminal55) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part55_16 : Segment (row55.fastSlot terminal55) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part55_20 : Segment (row55.fastSlot terminal55) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part55_24 : Segment (row55.fastSlot terminal55) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part55_28 : Segment (row55.fastSlot terminal55) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part55_32 : Segment (row55.fastSlot terminal55) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part55_36 : Segment (row55.fastSlot terminal55) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part55_40 : Segment (row55.fastSlot terminal55) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part55_44 : Segment (row55.fastSlot terminal55) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part55_48 : Segment (row55.fastSlot terminal55) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part55_52 : Segment (row55.fastSlot terminal55) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part55_56 : Segment (row55.fastSlot terminal55) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part55_60 : Segment (row55.fastSlot terminal55) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay55 : row55.run terminal55 = true :=
  row55.run_of_fast_segment (by decide) terminal55 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part55_0 part55_4) (combine part55_8 part55_12)) (combine (combine part55_16 part55_20) (combine part55_24 part55_28))) (combine (combine (combine part55_32 part55_36) (combine part55_40 part55_44)) (combine (combine part55_48 part55_52) (combine part55_56 part55_60))))

end Levine.RankThreeLowCharts
