import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data25
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal435 (_ : Nat) (s : List Nat) := index435.lookupStars (RankThreeLowData.stars 435) s

theorem tags435 : row435.agrees = true := by kernel_check_true

private theorem part435_0 : Segment (row435.fastSlot terminal435) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part435_4 : Segment (row435.fastSlot terminal435) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part435_8 : Segment (row435.fastSlot terminal435) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part435_12 : Segment (row435.fastSlot terminal435) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part435_16 : Segment (row435.fastSlot terminal435) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part435_20 : Segment (row435.fastSlot terminal435) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part435_24 : Segment (row435.fastSlot terminal435) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part435_28 : Segment (row435.fastSlot terminal435) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part435_32 : Segment (row435.fastSlot terminal435) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part435_36 : Segment (row435.fastSlot terminal435) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part435_40 : Segment (row435.fastSlot terminal435) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part435_44 : Segment (row435.fastSlot terminal435) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part435_48 : Segment (row435.fastSlot terminal435) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part435_52 : Segment (row435.fastSlot terminal435) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part435_56 : Segment (row435.fastSlot terminal435) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part435_60 : Segment (row435.fastSlot terminal435) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay435 : row435.run terminal435 = true :=
  row435.run_of_fast_segment (by decide) terminal435 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part435_0 part435_4) (combine part435_8 part435_12)) (combine (combine part435_16 part435_20) (combine part435_24 part435_28))) (combine (combine (combine part435_32 part435_36) (combine part435_40 part435_44)) (combine (combine part435_48 part435_52) (combine part435_56 part435_60))))

end Levine.RankThreeLowCharts
