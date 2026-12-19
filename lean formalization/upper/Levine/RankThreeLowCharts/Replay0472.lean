import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data28
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal472 (_ : Nat) (s : List Nat) := index472.lookupStars (RankThreeLowData.stars 472) s

theorem tags472 : row472.agrees = true := by kernel_check_true

private theorem part472_0 : Segment (row472.fastSlot terminal472) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part472_4 : Segment (row472.fastSlot terminal472) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part472_8 : Segment (row472.fastSlot terminal472) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part472_12 : Segment (row472.fastSlot terminal472) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part472_16 : Segment (row472.fastSlot terminal472) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part472_20 : Segment (row472.fastSlot terminal472) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part472_24 : Segment (row472.fastSlot terminal472) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part472_28 : Segment (row472.fastSlot terminal472) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part472_32 : Segment (row472.fastSlot terminal472) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part472_36 : Segment (row472.fastSlot terminal472) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part472_40 : Segment (row472.fastSlot terminal472) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part472_44 : Segment (row472.fastSlot terminal472) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part472_48 : Segment (row472.fastSlot terminal472) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part472_52 : Segment (row472.fastSlot terminal472) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part472_56 : Segment (row472.fastSlot terminal472) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part472_60 : Segment (row472.fastSlot terminal472) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay472 : row472.run terminal472 = true :=
  row472.run_of_fast_segment (by decide) terminal472 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part472_0 part472_4) (combine part472_8 part472_12)) (combine (combine part472_16 part472_20) (combine part472_24 part472_28))) (combine (combine (combine part472_32 part472_36) (combine part472_40 part472_44)) (combine (combine part472_48 part472_52) (combine part472_56 part472_60))))

end Levine.RankThreeLowCharts
