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

def terminal478 (_ : Nat) (s : List Nat) := index478.lookupStars (RankThreeLowData.stars 478) s

theorem tags478 : row478.agrees = true := by kernel_check_true

private theorem part478_0 : Segment (row478.fastSlot terminal478) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part478_4 : Segment (row478.fastSlot terminal478) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part478_8 : Segment (row478.fastSlot terminal478) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part478_12 : Segment (row478.fastSlot terminal478) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part478_16 : Segment (row478.fastSlot terminal478) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part478_20 : Segment (row478.fastSlot terminal478) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part478_24 : Segment (row478.fastSlot terminal478) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part478_28 : Segment (row478.fastSlot terminal478) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part478_32 : Segment (row478.fastSlot terminal478) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part478_36 : Segment (row478.fastSlot terminal478) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part478_40 : Segment (row478.fastSlot terminal478) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part478_44 : Segment (row478.fastSlot terminal478) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part478_48 : Segment (row478.fastSlot terminal478) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part478_52 : Segment (row478.fastSlot terminal478) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part478_56 : Segment (row478.fastSlot terminal478) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part478_60 : Segment (row478.fastSlot terminal478) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay478 : row478.run terminal478 = true :=
  row478.run_of_fast_segment (by decide) terminal478 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part478_0 part478_4) (combine part478_8 part478_12)) (combine (combine part478_16 part478_20) (combine part478_24 part478_28))) (combine (combine (combine part478_32 part478_36) (combine part478_40 part478_44)) (combine (combine part478_48 part478_52) (combine part478_56 part478_60))))

end Levine.RankThreeLowCharts
