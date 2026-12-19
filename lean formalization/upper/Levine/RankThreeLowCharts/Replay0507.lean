import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data29
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal507 (_ : Nat) (s : List Nat) := index507.lookupStars (RankThreeLowData.stars 507) s

theorem tags507 : row507.agrees = true := by kernel_check_true

private theorem part507_0 : Segment (row507.fastSlot terminal507) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part507_4 : Segment (row507.fastSlot terminal507) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part507_8 : Segment (row507.fastSlot terminal507) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part507_12 : Segment (row507.fastSlot terminal507) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part507_16 : Segment (row507.fastSlot terminal507) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part507_20 : Segment (row507.fastSlot terminal507) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part507_24 : Segment (row507.fastSlot terminal507) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part507_28 : Segment (row507.fastSlot terminal507) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part507_32 : Segment (row507.fastSlot terminal507) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part507_36 : Segment (row507.fastSlot terminal507) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part507_40 : Segment (row507.fastSlot terminal507) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part507_44 : Segment (row507.fastSlot terminal507) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part507_48 : Segment (row507.fastSlot terminal507) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part507_52 : Segment (row507.fastSlot terminal507) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part507_56 : Segment (row507.fastSlot terminal507) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part507_60 : Segment (row507.fastSlot terminal507) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay507 : row507.run terminal507 = true :=
  row507.run_of_fast_segment (by decide) terminal507 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part507_0 part507_4) (combine part507_8 part507_12)) (combine (combine part507_16 part507_20) (combine part507_24 part507_28))) (combine (combine (combine part507_32 part507_36) (combine part507_40 part507_44)) (combine (combine part507_48 part507_52) (combine part507_56 part507_60))))

end Levine.RankThreeLowCharts
