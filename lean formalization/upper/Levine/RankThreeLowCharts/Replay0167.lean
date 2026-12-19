import Levine.GraphSpanFlatGrow
import Levine.Quotient.CensusBoolean
import Levine.RankThreeLowCharts.Data11

namespace Levine.RankThreeLowCharts
open GraphCutSpan.Kernel
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def terminal167 (_ : Nat) (_ : List Nat) := false

theorem tags167 : row167.agrees = true := by kernel_check_true

private theorem part167_0 : Segment (row167.fastSlot terminal167) 0 4 :=
  @segment _ 0 4 (by kernel_check_true)
private theorem part167_4 : Segment (row167.fastSlot terminal167) 4 8 :=
  @segment _ 4 4 (by kernel_check_true)
private theorem part167_8 : Segment (row167.fastSlot terminal167) 8 12 :=
  @segment _ 8 4 (by kernel_check_true)
private theorem part167_12 : Segment (row167.fastSlot terminal167) 12 16 :=
  @segment _ 12 4 (by kernel_check_true)
private theorem part167_16 : Segment (row167.fastSlot terminal167) 16 20 :=
  @segment _ 16 4 (by kernel_check_true)
private theorem part167_20 : Segment (row167.fastSlot terminal167) 20 24 :=
  @segment _ 20 4 (by kernel_check_true)
private theorem part167_24 : Segment (row167.fastSlot terminal167) 24 28 :=
  @segment _ 24 4 (by kernel_check_true)
private theorem part167_28 : Segment (row167.fastSlot terminal167) 28 32 :=
  @segment _ 28 4 (by kernel_check_true)
private theorem part167_32 : Segment (row167.fastSlot terminal167) 32 36 :=
  @segment _ 32 4 (by kernel_check_true)
private theorem part167_36 : Segment (row167.fastSlot terminal167) 36 40 :=
  @segment _ 36 4 (by kernel_check_true)
private theorem part167_40 : Segment (row167.fastSlot terminal167) 40 44 :=
  @segment _ 40 4 (by kernel_check_true)
private theorem part167_44 : Segment (row167.fastSlot terminal167) 44 48 :=
  @segment _ 44 4 (by kernel_check_true)
private theorem part167_48 : Segment (row167.fastSlot terminal167) 48 52 :=
  @segment _ 48 4 (by kernel_check_true)
private theorem part167_52 : Segment (row167.fastSlot terminal167) 52 56 :=
  @segment _ 52 4 (by kernel_check_true)
private theorem part167_56 : Segment (row167.fastSlot terminal167) 56 60 :=
  @segment _ 56 4 (by kernel_check_true)
private theorem part167_60 : Segment (row167.fastSlot terminal167) 60 64 :=
  @segment _ 60 4 (by kernel_check_true)

theorem replay167 : row167.run terminal167 = true :=
  row167.run_of_fast_segment (by decide) terminal167 (n:=64) (by decide) (by kernel_check_true) (combine (combine (combine (combine part167_0 part167_4) (combine part167_8 part167_12)) (combine (combine part167_16 part167_20) (combine part167_24 part167_28))) (combine (combine (combine part167_32 part167_36) (combine part167_40 part167_44)) (combine (combine part167_48 part167_52) (combine part167_56 part167_60))))

end Levine.RankThreeLowCharts
