import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data42
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal857 (_ : Nat) (s : List Nat) := index857.lookupStars (RankThreeLowData.stars 857) s

theorem tags857 : row857.agrees = true := by kernel_check_true

private theorem part857_0 : Segment (row857.fastSlot terminal857) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part857_4 : Segment (row857.fastSlot terminal857) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part857_8 : Segment (row857.fastSlot terminal857) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part857_12 : Segment (row857.fastSlot terminal857) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part857_16 : Segment (row857.fastSlot terminal857) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part857_20 : Segment (row857.fastSlot terminal857) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part857_24 : Segment (row857.fastSlot terminal857) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part857_28 : Segment (row857.fastSlot terminal857) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part857_32 : Segment (row857.fastSlot terminal857) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part857_36 : Segment (row857.fastSlot terminal857) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part857_40 : Segment (row857.fastSlot terminal857) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part857_44 : Segment (row857.fastSlot terminal857) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part857_48 : Segment (row857.fastSlot terminal857) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part857_52 : Segment (row857.fastSlot terminal857) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part857_56 : Segment (row857.fastSlot terminal857) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part857_60 : Segment (row857.fastSlot terminal857) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay857 : row857.run terminal857 = true :=
  row857.run_of_fast_segment (by decide) terminal857 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part857_0 part857_4) (combine part857_8 part857_12)) (combine (combine part857_16 part857_20) (combine part857_24 part857_28))) (combine (combine (combine part857_32 part857_36) (combine part857_40 part857_44)) (combine (combine part857_48 part857_52) (combine part857_56 part857_60))))

end Levine.RankThreeLowCharts
