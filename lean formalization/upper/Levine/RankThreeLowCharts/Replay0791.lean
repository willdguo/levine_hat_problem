import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data39
import Levine.RankThreeLowData
import Levine.GraphSpanIndex

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal791 (_ : Nat) (s : List Nat) := index791.lookupStars (RankThreeLowData.stars 791) s

theorem tags791 : row791.agrees = true := by kernel_check_true

private theorem part791_0 : Segment (row791.fastSlot terminal791) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part791_4 : Segment (row791.fastSlot terminal791) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part791_8 : Segment (row791.fastSlot terminal791) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part791_12 : Segment (row791.fastSlot terminal791) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part791_16 : Segment (row791.fastSlot terminal791) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part791_20 : Segment (row791.fastSlot terminal791) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part791_24 : Segment (row791.fastSlot terminal791) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part791_28 : Segment (row791.fastSlot terminal791) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part791_32 : Segment (row791.fastSlot terminal791) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part791_36 : Segment (row791.fastSlot terminal791) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part791_40 : Segment (row791.fastSlot terminal791) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part791_44 : Segment (row791.fastSlot terminal791) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part791_48 : Segment (row791.fastSlot terminal791) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part791_52 : Segment (row791.fastSlot terminal791) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part791_56 : Segment (row791.fastSlot terminal791) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part791_60 : Segment (row791.fastSlot terminal791) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay791 : row791.run terminal791 = true :=
  row791.run_of_fast_segment (by decide) terminal791 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part791_0 part791_4) (combine part791_8 part791_12)) (combine (combine part791_16 part791_20) (combine part791_24 part791_28))) (combine (combine (combine part791_32 part791_36) (combine part791_40 part791_44)) (combine (combine part791_48 part791_52) (combine part791_56 part791_60))))

end Levine.RankThreeLowCharts
