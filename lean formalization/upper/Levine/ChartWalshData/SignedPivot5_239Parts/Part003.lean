import Levine.ChartWalshData.SignedPivot5_239Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_239

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 239 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_239


namespace Levine.ChartWalshPrice.SignedPivot5_239

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 2], [(8, 6), (8, 5), (8, 3), (8, 2), (7, 6), (7, 5), (7, 3), (7, 2), (6, 5), (6, 4), (5, 6), (6, 5), (4, 5), (5, 4), (2, 1), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_239


namespace Levine.ChartWalshPrice.SignedPivot5_239

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 239 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_239


namespace Levine.ChartWalshPrice.SignedPivot5_239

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

theorem paidImage8 : Star.test grid5.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage9 : Star.test grid5.rotate plan pool guard hints bank ⟨9, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage12 : Star.test grid5.rotate plan pool guard hints bank ⟨12, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage13 : Star.test grid5.rotate plan pool guard hints bank ⟨13, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_239
