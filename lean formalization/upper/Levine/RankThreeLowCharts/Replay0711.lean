import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data38
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal711 (_ : Nat) (s : List Nat) := index711.lookupStars (RankThreeLowData.stars 711) s

theorem tags711 : row711.agrees = true := by kernel_check_true

private theorem part711_0 : Segment (row711.fastSlot terminal711) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part711_4 : Segment (row711.fastSlot terminal711) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part711_8 : Segment (row711.fastSlot terminal711) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part711_12 : Segment (row711.fastSlot terminal711) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part711_16 : Segment (row711.fastSlot terminal711) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part711_20 : Segment (row711.fastSlot terminal711) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part711_24 : Segment (row711.fastSlot terminal711) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part711_28 : Segment (row711.fastSlot terminal711) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part711_32 : Segment (row711.fastSlot terminal711) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part711_36 : Segment (row711.fastSlot terminal711) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part711_40 : Segment (row711.fastSlot terminal711) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part711_44 : Segment (row711.fastSlot terminal711) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part711_48 : Segment (row711.fastSlot terminal711) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part711_52 : Segment (row711.fastSlot terminal711) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part711_56 : Segment (row711.fastSlot terminal711) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part711_60 : Segment (row711.fastSlot terminal711) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay711 : row711.run terminal711 = true :=
  row711.run_of_fast_segment (by decide) terminal711 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part711_0 part711_4) (combine part711_8 part711_12)) (combine (combine part711_16 part711_20) (combine part711_24 part711_28))) (combine (combine (combine part711_32 part711_36) (combine part711_40 part711_44)) (combine (combine part711_48 part711_52) (combine part711_56 part711_60))))

end Levine.RankThreeLowCharts
