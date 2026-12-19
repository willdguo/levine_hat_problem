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

def terminal47 (_ : Nat) (s : List Nat) := index47.lookupStars (RankThreeLowData.stars 47) s

theorem tags47 : row47.agrees = true := by kernel_check_true

private theorem part47_0 : Segment (row47.fastSlot terminal47) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part47_4 : Segment (row47.fastSlot terminal47) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part47_8 : Segment (row47.fastSlot terminal47) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part47_12 : Segment (row47.fastSlot terminal47) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part47_16 : Segment (row47.fastSlot terminal47) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part47_20 : Segment (row47.fastSlot terminal47) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part47_24 : Segment (row47.fastSlot terminal47) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part47_28 : Segment (row47.fastSlot terminal47) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part47_32 : Segment (row47.fastSlot terminal47) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part47_36 : Segment (row47.fastSlot terminal47) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part47_40 : Segment (row47.fastSlot terminal47) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part47_44 : Segment (row47.fastSlot terminal47) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part47_48 : Segment (row47.fastSlot terminal47) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part47_52 : Segment (row47.fastSlot terminal47) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part47_56 : Segment (row47.fastSlot terminal47) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part47_60 : Segment (row47.fastSlot terminal47) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay47 : row47.run terminal47 = true :=
  row47.run_of_fast_segment (by decide) terminal47 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part47_0 part47_4) (combine part47_8 part47_12)) (combine (combine part47_16 part47_20) (combine part47_24 part47_28))) (combine (combine (combine part47_32 part47_36) (combine part47_40 part47_44)) (combine (combine part47_48 part47_52) (combine part47_56 part47_60))))

end Levine.RankThreeLowCharts
