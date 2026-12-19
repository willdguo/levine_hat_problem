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

def terminal431 (_ : Nat) (s : List Nat) := index431.lookupStars (RankThreeLowData.stars 431) s

theorem tags431 : row431.agrees = true := by kernel_check_true

private theorem part431_0 : Segment (row431.fastSlot terminal431) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part431_4 : Segment (row431.fastSlot terminal431) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part431_8 : Segment (row431.fastSlot terminal431) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part431_12 : Segment (row431.fastSlot terminal431) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part431_16 : Segment (row431.fastSlot terminal431) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part431_20 : Segment (row431.fastSlot terminal431) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part431_24 : Segment (row431.fastSlot terminal431) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part431_28 : Segment (row431.fastSlot terminal431) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part431_32 : Segment (row431.fastSlot terminal431) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part431_36 : Segment (row431.fastSlot terminal431) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part431_40 : Segment (row431.fastSlot terminal431) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part431_44 : Segment (row431.fastSlot terminal431) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part431_48 : Segment (row431.fastSlot terminal431) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part431_52 : Segment (row431.fastSlot terminal431) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part431_56 : Segment (row431.fastSlot terminal431) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part431_60 : Segment (row431.fastSlot terminal431) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay431 : row431.run terminal431 = true :=
  row431.run_of_fast_segment (by decide) terminal431 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part431_0 part431_4) (combine part431_8 part431_12)) (combine (combine part431_16 part431_20) (combine part431_24 part431_28))) (combine (combine (combine part431_32 part431_36) (combine part431_40 part431_44)) (combine (combine part431_48 part431_52) (combine part431_56 part431_60))))

end Levine.RankThreeLowCharts
