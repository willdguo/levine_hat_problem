import Levine.ChartWalshPackedImageLiterals
import Levine.ChartWalshData.SignedPivot6_177Parts.Part043

namespace Levine.ChartWalshPrice.SignedPivot6_177.Image051

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open private full from Levine.LocalDoubleFullMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry : Sparse.Entry 18 := ⟨scheme51, [0, 16, 1, 2, 17, 18, 3, 19, 4, 20, 21, 22, 23, 24, 5, 6, 7, 25, 26, 8, 9], addr51⟩
theorem entry_ok : bank ⟨51, by decide⟩ = ⟨18, some entry⟩ := rfl
theorem scheme_ok : entry.scheme.valid 6 ⟨51, by decide⟩ = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_177.Image051
