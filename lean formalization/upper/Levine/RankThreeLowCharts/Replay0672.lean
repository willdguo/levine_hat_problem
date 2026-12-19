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

def terminal672 (_ : Nat) (s : List Nat) := index672.lookupStars (RankThreeLowData.stars 672) s

theorem tags672 : row672.agrees = true := by kernel_check_true

private theorem part672_0 : Segment (row672.fastSlot terminal672) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part672_4 : Segment (row672.fastSlot terminal672) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part672_8 : Segment (row672.fastSlot terminal672) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part672_12 : Segment (row672.fastSlot terminal672) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part672_16 : Segment (row672.fastSlot terminal672) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part672_20 : Segment (row672.fastSlot terminal672) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part672_24 : Segment (row672.fastSlot terminal672) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part672_28 : Segment (row672.fastSlot terminal672) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part672_32 : Segment (row672.fastSlot terminal672) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part672_36 : Segment (row672.fastSlot terminal672) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part672_40 : Segment (row672.fastSlot terminal672) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part672_44 : Segment (row672.fastSlot terminal672) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part672_48 : Segment (row672.fastSlot terminal672) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part672_52 : Segment (row672.fastSlot terminal672) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part672_56 : Segment (row672.fastSlot terminal672) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part672_60 : Segment (row672.fastSlot terminal672) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay672 : row672.run terminal672 = true :=
  row672.run_of_fast_segment (by decide) terminal672 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part672_0 part672_4) (combine part672_8 part672_12)) (combine (combine part672_16 part672_20) (combine part672_24 part672_28))) (combine (combine (combine part672_32 part672_36) (combine part672_40 part672_44)) (combine (combine part672_48 part672_52) (combine part672_56 part672_60))))

end Levine.RankThreeLowCharts
