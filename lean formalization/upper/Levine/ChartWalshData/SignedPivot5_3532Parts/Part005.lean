import Levine.ChartWalshData.SignedPivot5_3532Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(8, 6), (7, 4), (6, 8), (6, 4), (8, 6), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3532


namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3532 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3532


namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid5.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid5.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test grid5.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test grid5.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test grid5.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test grid5.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage8 : Star.test grid5.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage9 : Star.test grid5.rotate plan pool guard hints bank ⟨9, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3532


namespace Levine.ChartWalshPrice.SignedPivot5_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage10 : Star.test grid5.rotate plan pool guard hints bank ⟨10, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage11 : Star.test grid5.rotate plan pool guard hints bank ⟨11, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage16 : Star.test grid5.rotate plan pool guard hints bank ⟨16, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage18 : Star.test grid5.rotate plan pool guard hints bank ⟨18, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage19 : Star.test grid5.rotate plan pool guard hints bank ⟨19, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage20 : Star.test grid5.rotate plan pool guard hints bank ⟨20, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage22 : Star.test grid5.rotate plan pool guard hints bank ⟨22, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage23 : Star.test grid5.rotate plan pool guard hints bank ⟨23, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3532
