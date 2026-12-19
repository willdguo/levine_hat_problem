import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data41
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal830 (_ : Nat) (s : List Nat) := index830.lookupStars (RankThreeLowData.stars 830) s

theorem tags830 : row830.agrees = true := by kernel_check_true

private theorem part830_0 : Segment (row830.fastSlot terminal830) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part830_4 : Segment (row830.fastSlot terminal830) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part830_8 : Segment (row830.fastSlot terminal830) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part830_12 : Segment (row830.fastSlot terminal830) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part830_16 : Segment (row830.fastSlot terminal830) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part830_20 : Segment (row830.fastSlot terminal830) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part830_24 : Segment (row830.fastSlot terminal830) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part830_28 : Segment (row830.fastSlot terminal830) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part830_32 : Segment (row830.fastSlot terminal830) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part830_36 : Segment (row830.fastSlot terminal830) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part830_40 : Segment (row830.fastSlot terminal830) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part830_44 : Segment (row830.fastSlot terminal830) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part830_48 : Segment (row830.fastSlot terminal830) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part830_52 : Segment (row830.fastSlot terminal830) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part830_56 : Segment (row830.fastSlot terminal830) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part830_60 : Segment (row830.fastSlot terminal830) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay830 : row830.run terminal830 = true :=
  row830.run_of_fast_segment (by decide) terminal830 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part830_0 part830_4) (combine part830_8 part830_12)) (combine (combine part830_16 part830_20) (combine part830_24 part830_28))) (combine (combine (combine part830_32 part830_36) (combine part830_40 part830_44)) (combine (combine part830_48 part830_52) (combine part830_56 part830_60))))

end Levine.RankThreeLowCharts
