import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data24
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal405 (_ : Nat) (s : List Nat) := index405.lookupStars (RankThreeLowData.stars 405) s

theorem tags405 : row405.agrees = true := by kernel_check_true

private theorem part405_0 : Segment (row405.fastSlot terminal405) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part405_4 : Segment (row405.fastSlot terminal405) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part405_8 : Segment (row405.fastSlot terminal405) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part405_12 : Segment (row405.fastSlot terminal405) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part405_16 : Segment (row405.fastSlot terminal405) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part405_20 : Segment (row405.fastSlot terminal405) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part405_24 : Segment (row405.fastSlot terminal405) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part405_28 : Segment (row405.fastSlot terminal405) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part405_32 : Segment (row405.fastSlot terminal405) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part405_36 : Segment (row405.fastSlot terminal405) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part405_40 : Segment (row405.fastSlot terminal405) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part405_44 : Segment (row405.fastSlot terminal405) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part405_48 : Segment (row405.fastSlot terminal405) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part405_52 : Segment (row405.fastSlot terminal405) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part405_56 : Segment (row405.fastSlot terminal405) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part405_60 : Segment (row405.fastSlot terminal405) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay405 : row405.run terminal405 = true :=
  row405.run_of_fast_segment (by decide) terminal405 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part405_0 part405_4) (combine part405_8 part405_12)) (combine (combine part405_16 part405_20) (combine part405_24 part405_28))) (combine (combine (combine part405_32 part405_36) (combine part405_40 part405_44)) (combine (combine part405_48 part405_52) (combine part405_56 part405_60))))

end Levine.RankThreeLowCharts
