import Levine.ChartWalshData.SignedPivot4_490Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0, 2, 3], [(7, 6), (7, 5), (7, 1), (7, 0), (6, 7), (6, 5), (6, 1), (6, 0), (5, 7), (5, 6), (5, 1), (5, 0), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 0), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 490 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid4.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test grid4.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test grid4.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage16 : Star.test grid4.rotate plan pool guard hints bank ⟨16, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage17 : Star.test grid4.rotate plan pool guard hints bank ⟨17, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage20 : Star.test grid4.rotate plan pool guard hints bank ⟨20, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage29 : Star.test grid4.rotate plan pool guard hints bank ⟨29, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_490


namespace Levine.ChartWalshPrice.SignedPivot4_490

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage51 : Star.test grid4.rotate plan pool guard hints bank ⟨51, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_490
