import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data31
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal523 (_ : Nat) (s : List Nat) := index523.lookupStars (RankThreeLowData.stars 523) s

theorem tags523 : row523.agrees = true := by kernel_check_true

private theorem part523_0 : Segment (row523.fastSlot terminal523) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part523_4 : Segment (row523.fastSlot terminal523) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part523_8 : Segment (row523.fastSlot terminal523) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part523_12 : Segment (row523.fastSlot terminal523) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part523_16 : Segment (row523.fastSlot terminal523) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part523_20 : Segment (row523.fastSlot terminal523) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part523_24 : Segment (row523.fastSlot terminal523) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part523_28 : Segment (row523.fastSlot terminal523) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part523_32 : Segment (row523.fastSlot terminal523) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part523_36 : Segment (row523.fastSlot terminal523) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part523_40 : Segment (row523.fastSlot terminal523) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part523_44 : Segment (row523.fastSlot terminal523) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part523_48 : Segment (row523.fastSlot terminal523) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part523_52 : Segment (row523.fastSlot terminal523) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part523_56 : Segment (row523.fastSlot terminal523) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part523_60 : Segment (row523.fastSlot terminal523) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay523 : row523.run terminal523 = true :=
  row523.run_of_fast_segment (by decide) terminal523 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part523_0 part523_4) (combine part523_8 part523_12)) (combine (combine part523_16 part523_20) (combine part523_24 part523_28))) (combine (combine (combine part523_32 part523_36) (combine part523_40 part523_44)) (combine (combine part523_48 part523_52) (combine part523_56 part523_60))))

end Levine.RankThreeLowCharts
