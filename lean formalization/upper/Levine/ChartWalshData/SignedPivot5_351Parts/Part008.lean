import Levine.ChartWalshData.SignedPivot5_351Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 351 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1, 0], [(8, 3), (6, 8), (6, 7), (6, 4), (6, 3), (6, 1), (2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 351 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_351


namespace Levine.ChartWalshPrice.SignedPivot5_351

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

theorem paidImage5 : Star.test grid5.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test grid5.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage8 : Star.test grid5.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage9 : Star.test grid5.rotate plan pool guard hints bank ⟨9, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_351
