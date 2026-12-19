import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data43
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal966 (_ : Nat) (s : List Nat) := index966.lookupStars (RankThreeLowData.stars 966) s

theorem tags966 : row966.agrees = true := by kernel_check_true

private theorem part966_0 : Segment (row966.fastSlot terminal966) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part966_4 : Segment (row966.fastSlot terminal966) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part966_8 : Segment (row966.fastSlot terminal966) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part966_12 : Segment (row966.fastSlot terminal966) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part966_16 : Segment (row966.fastSlot terminal966) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part966_20 : Segment (row966.fastSlot terminal966) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part966_24 : Segment (row966.fastSlot terminal966) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part966_28 : Segment (row966.fastSlot terminal966) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part966_32 : Segment (row966.fastSlot terminal966) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part966_36 : Segment (row966.fastSlot terminal966) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part966_40 : Segment (row966.fastSlot terminal966) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part966_44 : Segment (row966.fastSlot terminal966) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part966_48 : Segment (row966.fastSlot terminal966) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part966_52 : Segment (row966.fastSlot terminal966) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part966_56 : Segment (row966.fastSlot terminal966) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part966_60 : Segment (row966.fastSlot terminal966) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay966 : row966.run terminal966 = true :=
  row966.run_of_fast_segment (by decide) terminal966 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part966_0 part966_4) (combine part966_8 part966_12)) (combine (combine part966_16 part966_20) (combine part966_24 part966_28))) (combine (combine (combine part966_32 part966_36) (combine part966_40 part966_44)) (combine (combine part966_48 part966_52) (combine part966_56 part966_60))))

end Levine.RankThreeLowCharts
